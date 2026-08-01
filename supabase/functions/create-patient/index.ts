import "jsr:@supabase/functions-js/edge-runtime.d.ts";
import { createClient } from "jsr:@supabase/supabase-js@2";
import { corsHeaders } from "../_shared/cors.ts";
import { errorMessage } from "../_shared/error.ts";

// Contrato de entrada: { dni: string, name: string, birth_date?: string, gender?: string, phone?: string }
//
// Alta de paciente por DNI. No usa LLM: a diferencia de diagnostico y
// prescripcion, estos son datos estructurados que el medico completa
// en un formulario, no texto libre a interpretar.
//
// Identificar si un paciente YA existe es una lectura simple: el front
// puede hacer un SELECT directo a la tabla `patients` por dni (tiene
// policy authenticated_read). Esta funcion es solo para el alta.

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") {
    return new Response(null, { headers: corsHeaders });
  }

  try {
    const { dni, name, birth_date, gender, phone } = await req.json();

    if (!dni || !name) {
      return new Response(JSON.stringify({ error: "dni y name son requeridos" }), {
        status: 400,
        headers: { ...corsHeaders, "Content-Type": "application/json" },
      });
    }

    const supabase = createClient(
      Deno.env.get("SUPABASE_URL")!,
      Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!
    );

    const { data: existing, error: existingError } = await supabase
      .from("patients")
      .select("id, dni, resource")
      .eq("dni", dni)
      .maybeSingle();
    if (existingError) throw existingError;

    if (existing) {
      return new Response(JSON.stringify({ patient: existing, created: false }), {
        status: 409,
        headers: { ...corsHeaders, "Content-Type": "application/json" },
      });
    }

    const resource: Record<string, unknown> = {
      resourceType: "Patient",
      identifier: [{ system: "DNI", value: dni }],
      name: [{ text: name }],
    };
    if (birth_date) resource.birthDate = birth_date;
    if (gender) resource.gender = gender;
    if (phone) resource.telecom = [{ system: "phone", value: phone, use: "mobile" }];

    const { data: created, error: insertError } = await supabase
      .from("patients")
      .insert({ dni, resource })
      .select("id, dni, resource")
      .single();
    if (insertError) throw insertError;

    return new Response(JSON.stringify({ patient: created, created: true }), {
      status: 201,
      headers: { ...corsHeaders, "Content-Type": "application/json" },
    });
  } catch (err) {
    console.error("[create-patient]", err);
    return new Response(JSON.stringify({ error: errorMessage(err) }), {
      status: 500,
      headers: { ...corsHeaders, "Content-Type": "application/json" },
    });
  }
});
