# TekoNex — Grupo 22

> Este es el README del equipo. El `README.md` de la raíz es el de los
> organizadores de la hackathon (credenciales de Git y de la BD que ellos
> proveen) — no se toca. Contexto completo del proyecto en
> [PROJECT_CONTEXT.md](../PROJECT_CONTEXT.md).

## Qué es

Historia clínica unificada del paciente. Un médico diagnostica y prescribe
en lenguaje natural, la IA lo estructura a FHIR, se valida contra alergias
y medicación activa, y otro médico de otra institución (sin acceso previo)
puede ver el resumen del paciente ingresando su DNI. La receta llega al
paciente por WhatsApp en PDF.

Ver el recorrido completo del demo en
[PROJECT_CONTEXT.md](../PROJECT_CONTEXT.md#el-recorrido-del-demo-camino-feliz--esto-es-lo-que-se-construye).

## Stack

- **Front**: Vue 3 + Vite, desplegado en AWS Amplify. Ver
  [/frontend/README.md](../frontend/README.md).
- **Backend + BD**: Supabase completo (Postgres+JSONB, Auth, Storage, Edge
  Functions). Ver [/supabase/AGENTS.md](../supabase/AGENTS.md).
- **IA**: LLM (Gemini vía Google AI Studio), invocado solo desde Edge
  Functions.
- **n8n**: VPS externo, fuera del repo. Ver [/n8n/README.md](../n8n/README.md).

## Estructura del repo

Ver la sección ["Estructura del repo"](../PROJECT_CONTEXT.md#estructura-del-repo)
en PROJECT_CONTEXT.md.

## Cómo levantar cada pieza

- Front: [/frontend/README.md](../frontend/README.md) — Proyecto Vue 3 + Vite inicializado. `cd frontend && npm install && npm run dev`.
- Supabase: [/supabase/AGENTS.md](../supabase/AGENTS.md) — TODO, pendiente `supabase init`.
- n8n: [/n8n/README.md](../n8n/README.md) — corre en VPS propio, no se levanta desde este repo.

## Reglas de trabajo

Ver [AGENTS.md](../AGENTS.md) en la raíz para los invariantes del proyecto
(dónde vive la lógica, contratos FHIR, modelo de datos, etc.).

- Git: rama por persona, merges seguidos.
- Regla mental: "¿esto aparece en el demo?" Si no, no se toca.
