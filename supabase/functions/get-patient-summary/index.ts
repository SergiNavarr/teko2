import "jsr:@supabase/functions-js/edge-runtime.d.ts";
import { createClient } from "jsr:@supabase/supabase-js@2";
import { corsHeaders } from "../_shared/cors.ts";
import { structureWithLLM } from "../_shared/llm.ts";
import { errorMessage } from "../_shared/error.ts";

// Contrato de entrada: { dni: string }
//
// Este es el "salto de institucion": busca al paciente por DNI y arma
// un resumen clinico con IA a partir de TODA su historia, sin importar
// que institucion registro cada recurso (organization_id de esas
// tablas es solo procedencia, nunca filtro).

const SYSTEM_PROMPT = `Sos un asistente clinico que sintetiza la historia clinica de un paciente para que un medico la entienda en 15 segundos.
Recibis los recursos FHIR del paciente (condiciones, medicacion, alergias, observaciones) y respondes UNICAMENTE un JSON con esta forma exacta:
{
  "summary_text": string (resumen narrativo breve en espanol, 2-4 oraciones),
  "active_conditions": [string],
  "active_medications": [string],
  "allergies": [string],
  "recent_studies": [string]
}
Cada item de las listas es una descripcion corta y legible, no el JSON crudo. Si una lista esta vacia, devolvela como [].
No incluyas texto fuera del JSON.`;

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") {
    return new Response(null, { headers: corsHeaders });
  }

  try {
    const { dni } = await req.json();
    if (!dni) {
      return new Response(JSON.stringify({ error: "dni es requerido" }), {
        status: 400,
        headers: { ...corsHeaders, "Content-Type": "application/json" },
      });
    }

    const supabase = createClient(
      Deno.env.get("SUPABASE_URL")!,
      Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!
    );

    const { data: patient, error: patientError } = await supabase
      .from("patients")
      .select("id, dni, resource")
      .eq("dni", dni)
      .maybeSingle();
    if (patientError) throw patientError;
    if (!patient) {
      return new Response(JSON.stringify({ error: "Paciente no encontrado" }), {
        status: 404,
        headers: { ...corsHeaders, "Content-Type": "application/json" },
      });
    }

    const [conditions, medicationRequests, allergies, observations, documentReferences, organizations] = await Promise.all([
      supabase.from("conditions").select("resource, organization_id, created_at").eq("patient_id", patient.id),
      supabase.from("medication_requests").select("resource, organization_id, created_at").eq("patient_id", patient.id).eq("status", "active"),
      supabase.from("allergy_intolerances").select("resource, organization_id, created_at").eq("patient_id", patient.id),
      supabase.from("observations").select("resource, organization_id, created_at").eq("patient_id", patient.id),
      supabase.from("document_references").select("resource, organization_id, created_at").eq("patient_id", patient.id),
      supabase.from("organizations").select("id, name"),
    ]);
    for (const r of [conditions, medicationRequests, allergies, observations, documentReferences, organizations]) {
      if (r.error) throw r.error;
    }

    // organization_id es procedencia (que institucion registro el recurso),
    // NUNCA se uso como filtro arriba -- esto es "el salto de institucion":
    // se trae TODA la historia sin importar quien la genero.
    const orgNameById = Object.fromEntries((organizations.data ?? []).map((o) => [o.id, o.name]));
    const withOrigin = (rows: { resource: unknown; organization_id: string | null; created_at: string }[]) =>
      rows.map((r) => ({
        resource: r.resource,
        institution: orgNameById[r.organization_id ?? ""] ?? null,
        created_at: r.created_at,
      }));

    const raw = {
      conditions: withOrigin(conditions.data ?? []),
      medication_requests: withOrigin(medicationRequests.data ?? []),
      allergy_intolerances: withOrigin(allergies.data ?? []),
      observations: withOrigin(observations.data ?? []),
      document_references: withOrigin(documentReferences.data ?? []),
    };

    const aiSummary = await structureWithLLM(SYSTEM_PROMPT, JSON.stringify(raw));

    return new Response(
      JSON.stringify({ patient: { id: patient.id, dni: patient.dni, resource: patient.resource }, ai_summary: aiSummary, raw }),
      { headers: { ...corsHeaders, "Content-Type": "application/json" } }
    );
  } catch (err) {
    console.error("[get-patient-summary]", err);
    return new Response(JSON.stringify({ error: errorMessage(err) }), {
      status: 500,
      headers: { ...corsHeaders, "Content-Type": "application/json" },
    });
  }
});
