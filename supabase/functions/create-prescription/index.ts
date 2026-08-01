import "jsr:@supabase/functions-js/edge-runtime.d.ts";
import { createClient } from "jsr:@supabase/supabase-js@2";
import { PDFDocument, StandardFonts } from "npm:pdf-lib@1.17.1";
import { corsHeaders } from "../_shared/cors.ts";
import { structureWithLLM } from "../_shared/llm.ts";
import { errorMessage } from "../_shared/error.ts";

const RECETAS_BUCKET = "recetas";

// Contrato de entrada:
// { patient_id: uuid, practitioner_id: uuid, diagnosis_text?: string, prescription_text: string }
//
// Estructura diagnostico -> Condition y prescripcion -> MedicationRequest
// con el LLM, valida contra alergias y medicacion activa del paciente,
// y guarda los recursos. El JSON FHIR que devuelve el LLM se guarda tal
// cual en `resource`, sin traducirlo.

const SYSTEM_PROMPT = `Sos un asistente clinico que estructura texto libre en espanol a recursos FHIR.
Dado un diagnostico y/o una prescripcion en lenguaje natural, mas la lista de alergias y medicacion activa del paciente, respondes UNICAMENTE un JSON con esta forma exacta:
{
  "condition": <recurso FHIR Condition valido, o null si no hay diagnostico>,
  "medication_request": <recurso FHIR MedicationRequest valido>,
  "alert": { "has_conflict": boolean, "message": string o null }
}
Reglas OBLIGATORIAS de forma (se usan para mostrarle la receta al paciente, no son opcionales):
- "medication_request.medicationCodeableConcept.text" SIEMPRE debe existir: el nombre del medicamento en espanol, legible (ademas de "coding" si queres agregarlo).
- "medication_request.dosageInstruction[0].text" SIEMPRE debe existir: la indicacion completa en una oracion legible en espanol (ej: "500 mg cada 8 horas por 7 dias"), ademas de los campos estructurados (timing, doseQuantity) si los agregas.
"alert.has_conflict" es true si la prescripcion entra en conflicto con alguna alergia o interactua con la medicacion activa listada. "message" explica el conflicto en espanol claro, o null si no hay conflicto.
No incluyas texto fuera del JSON.`;

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") {
    return new Response(null, { headers: corsHeaders });
  }

  try {
    const { patient_id, practitioner_id, diagnosis_text, prescription_text } = await req.json();

    if (!patient_id || !practitioner_id || !prescription_text) {
      return new Response(
        JSON.stringify({ error: "patient_id, practitioner_id y prescription_text son requeridos" }),
        { status: 400, headers: { ...corsHeaders, "Content-Type": "application/json" } }
      );
    }

    const supabaseUrl = Deno.env.get("SUPABASE_URL")!;
    const supabase = createClient(supabaseUrl, Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!);

    const [{ data: practitioner, error: practitionerError }, { data: patient, error: patientError }] =
      await Promise.all([
        supabase.from("practitioners").select("organization_id, resource").eq("id", practitioner_id).single(),
        supabase.from("patients").select("resource").eq("id", patient_id).single(),
      ]);
    if (practitionerError) throw practitionerError;
    if (patientError) throw patientError;

    const [{ data: allergies, error: allergiesError }, { data: activeMeds, error: activeMedsError }] =
      await Promise.all([
        supabase.from("allergy_intolerances").select("resource").eq("patient_id", patient_id),
        supabase.from("medication_requests").select("resource").eq("patient_id", patient_id).eq("status", "active"),
      ]);
    if (allergiesError) throw allergiesError;
    if (activeMedsError) throw activeMedsError;

    const userPrompt = JSON.stringify({
      diagnosis_text: diagnosis_text ?? null,
      prescription_text,
      allergies: (allergies ?? []).map((a) => a.resource),
      active_medication_requests: (activeMeds ?? []).map((m) => m.resource),
    });

    const structured = await structureWithLLM(SYSTEM_PROMPT, userPrompt);
    const organizationId = practitioner?.organization_id ?? null;

    if (structured.condition) {
      const { error } = await supabase.from("conditions").insert({
        patient_id,
        clinical_status: structured.condition.clinicalStatus?.coding?.[0]?.code ?? "active",
        resource: structured.condition,
        organization_id: organizationId,
      });
      if (error) throw error;
    }

    const { data: insertedMed, error: medError } = await supabase
      .from("medication_requests")
      .insert({
        patient_id,
        practitioner_id,
        status: structured.medication_request.status ?? "active",
        resource: structured.medication_request,
        organization_id: organizationId,
      })
      .select("id")
      .single();
    if (medError) throw medError;

    // Genera el PDF de la receta (con QR) y dispara el webhook de WhatsApp
    // a n8n (workflow tekonex-salida-receta). Best-effort: si esto falla
    // (n8n todavia en construccion, paciente sin telefono, etc.) NO rompe
    // la respuesta principal -- ya se estructuro, valido y guardo todo.
    let whatsapp: { sent: boolean; error?: string } = { sent: false };
    try {
      const patientName = patient?.resource?.name?.[0]?.text ?? "Paciente";
      const patientPhone = patient?.resource?.telecom?.[0]?.value ?? null;
      const practitionerName = practitioner?.resource?.name?.[0]?.text ?? "Profesional";
      const medicationConcept = structured.medication_request?.medicationCodeableConcept;
      const medicationName = medicationConcept?.text ?? medicationConcept?.coding?.[0]?.display ?? "Medicacion";
      const dosage = structured.medication_request?.dosageInstruction?.[0];
      const doseQty = dosage?.doseAndRate?.[0]?.doseQuantity ?? dosage?.doseQuantity;
      const dosageText =
        dosage?.text ??
        (doseQty ? `${doseQty.value ?? ""} ${doseQty.unit ?? ""}`.trim() : "segun indicacion medica");

      if (!patientPhone) throw new Error("Paciente sin telefono registrado, no se puede enviar por WhatsApp");

      const pdfPath = `receta-${insertedMed.id}.pdf`;
      const pdfUrl = `${supabaseUrl}/storage/v1/object/public/${RECETAS_BUCKET}/${pdfPath}`;

      const pdfBytes = await buildPrescriptionPdf({
        patientName,
        medicationName,
        dosageText,
        practitionerName,
        verifyUrl: pdfUrl,
      });

      const { error: uploadError } = await supabase.storage
        .from(RECETAS_BUCKET)
        .upload(pdfPath, pdfBytes, { contentType: "application/pdf", upsert: true });
      if (uploadError) throw uploadError;

      const webhookUrl = Deno.env.get("N8N_WEBHOOK_URL");
      if (!webhookUrl) throw new Error("N8N_WEBHOOK_URL no configurada");

      const mensaje = `Receta: ${medicationName} — ${dosageText}. Dr/a: ${practitionerName}.`;
      const webhookRes = await fetch(webhookUrl, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ telefono: patientPhone, paciente: patientName, mensaje, pdf_url: pdfUrl }),
      });
      if (!webhookRes.ok) {
        throw new Error(`n8n webhook error ${webhookRes.status}: ${await webhookRes.text()}`);
      }

      whatsapp = { sent: true };
    } catch (whatsappErr) {
      console.error("[create-prescription] whatsapp/pdf", whatsappErr);
      whatsapp = { sent: false, error: errorMessage(whatsappErr) };
    }

    return new Response(JSON.stringify({ ...structured, whatsapp }), {
      headers: { ...corsHeaders, "Content-Type": "application/json" },
    });
  } catch (err) {
    console.error("[create-prescription]", err);
    return new Response(JSON.stringify({ error: errorMessage(err) }), {
      status: 500,
      headers: { ...corsHeaders, "Content-Type": "application/json" },
    });
  }
});

async function buildPrescriptionPdf(opts: {
  patientName: string;
  medicationName: string;
  dosageText: string;
  practitionerName: string;
  verifyUrl: string;
}): Promise<Uint8Array> {
  const qrRes = await fetch(
    `https://api.qrserver.com/v1/create-qr-code/?size=300x300&data=${encodeURIComponent(opts.verifyUrl)}`
  );
  if (!qrRes.ok) throw new Error(`No se pudo generar el QR: ${qrRes.status}`);
  const qrBytes = new Uint8Array(await qrRes.arrayBuffer());

  const pdfDoc = await PDFDocument.create();
  const page = pdfDoc.addPage([400, 550]);
  const font = await pdfDoc.embedFont(StandardFonts.Helvetica);
  const bold = await pdfDoc.embedFont(StandardFonts.HelveticaBold);

  let y = 500;
  page.drawText("TekoNex - Receta Medica", { x: 40, y, size: 16, font: bold });
  y -= 40;
  page.drawText(`Paciente: ${opts.patientName}`, { x: 40, y, size: 12, font });
  y -= 20;
  page.drawText(`Medicacion: ${opts.medicationName}`, { x: 40, y, size: 12, font });
  y -= 20;
  page.drawText(`Indicacion: ${opts.dosageText}`, { x: 40, y, size: 12, font });
  y -= 20;
  page.drawText(`Profesional: ${opts.practitionerName}`, { x: 40, y, size: 12, font });
  y -= 20;
  page.drawText(`Fecha: ${new Date().toISOString().split("T")[0]}`, { x: 40, y, size: 12, font });

  const qrImage = await pdfDoc.embedPng(qrBytes);
  page.drawImage(qrImage, { x: 100, y: 120, width: 200, height: 200 });
  page.drawText("Escanea para verificar", { x: 110, y: 100, size: 10, font });

  return await pdfDoc.save();
}
