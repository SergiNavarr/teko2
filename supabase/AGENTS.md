# AGENTS.md — /supabase

Backend completo del proyecto: Postgres, Auth, Storage y Edge Functions.
Ver también el [AGENTS.md de la raíz](../AGENTS.md) para los invariantes
generales del proyecto.

## Toda la lógica vive acá

Este es el **único lugar** del repo que escribe en la base de datos con
lógica de negocio/clínica. Las Edge Functions (`functions/`, TypeScript/Deno)
son responsables de:

- Estructurar el diagnóstico en lenguaje natural del médico → recurso FHIR
  `Condition`, usando el LLM.
- Estructurar la prescripción en lenguaje natural → recurso FHIR
  `MedicationRequest`, usando el LLM.
- Validar la prescripción contra `allergy_intolerances` y
  `medication_requests` activos del paciente antes de guardar → alertar si
  hay conflicto.
- Armar el resumen clínico del paciente (síntesis vía LLM) para el "salto
  de institución".
- Disparar el webhook hacia n8n (salida de receta por WhatsApp, etc.).

El front puede leer directo vía su cliente Supabase para lecturas simples,
pero **nunca escribe con lógica** — eso siempre pasa por una función acá.

## LLM (Gemini)

- La API key del LLM vive solo en variables de entorno de Supabase
  (secrets de Edge Functions). Nunca en el front, nunca en el código
  versionado.
- El LLM se invoca solo desde `functions/`.

## Modelo de datos

Ver el patrón completo (columnas + `resource` JSONB) en
[PROJECT_CONTEXT.md](../PROJECT_CONTEXT.md#modelo-de-datos). El JSON FHIR
nunca se traduce: se produce, se guarda y se devuelve tal cual.

No hay validación de esquema FHIR estricta a nivel de base de datos
(sin JSON Schema constraints en Postgres) — la forma la garantizan la IA
y las Edge Functions.

## Multi-tenant (institución = tenant) — invariante importante

Se preparó el terreno para multi-tenant sin tocar el camino feliz del
demo. Detalle completo y lo que queda pendiente en
[MULTITENANT_ROADMAP.md](./MULTITENANT_ROADMAP.md).

- Tabla `organizations` (instituciones: hospital/clínica/consultorio).
- `practitioners.organization_id` — el profesional pertenece a una
  institución. `practitioners.user_id -> auth.users(id)` — vínculo con
  Auth (prerrequisito para cualquier RLS futura por organización).
- `organization_id` en `conditions`, `medication_requests`,
  `allergy_intolerances`, `observations`, `document_references` —
  **solo procedencia** (qué institución registró el recurso).
  **Nunca usar esta columna como filtro en un `SELECT`** de estas tablas
  ni de `patients`: el paciente y su historia son transversales a las
  instituciones — ese cruce es el diferencial del producto. No agregar
  un `WHERE organization_id = ...` a ninguna lectura de historia clínica.

## RLS actual (no modificar sin revisar MULTITENANT_ROADMAP.md)

Todas las tablas (`patients`, `practitioners`, `organizations` y las 5
tablas clínicas) tienen RLS habilitado con una única policy:
`authenticated_read` — `SELECT` para el rol `authenticated`,
`USING (true)`. Es decir: cualquier profesional logueado lee cualquier
fila de cualquier tabla. Esto es intencional y es lo que sostiene el
"salto de institución" del demo. No hay policies de INSERT/UPDATE/DELETE
para `anon`/`authenticated` — esas escrituras solo las hace
`service_role` desde Edge Functions.

RLS scoped por organización y consentimiento paciente→institución con
enforcement quedaron **a propósito** fuera de esta etapa (ver
MULTITENANT_ROADMAP.md) para no arriesgar el demo con una policy mal
escrita.

## Estado actual

- El esquema núcleo (`patients`, `practitioners`, `medication_requests`,
  `allergy_intolerances`, `conditions`, `observations`,
  `document_references`) y la preparación de multi-tenant están
  **aplicados en el proyecto remoto de Supabase ("TekoNex") y
  versionados** en `migrations/` (5 archivos `.sql`).
- Todas las tablas núcleo tienen **0 filas** salvo `organizations` (2) y
  `practitioners` (2 de prueba, una por organización) — datos semilla
  para probar el modelo multi-tenant, no datos reales del demo.
- **`supabase init` todavía no se corrió** en este repo — no existe
  `config.toml` ni el resto del andamiaje del CLI. Las migraciones se
  aplicaron directo contra el proyecto remoto vía MCP, no con el CLI
  local.
- `functions/` sigue vacío (solo `.gitkeep`) — ninguna Edge Function
  implementada todavía.
- Auth para login del profesional **no está configurado** (no hay
  provider habilitado ni flujo de login), aunque ya existe la columna
  `practitioners.user_id` para vincular la sesión de Auth con el
  profesional cuando se configure.
- El front (`frontend/src/lib/supabase.js`) ya tiene el cliente de
  Supabase armado y lee `VITE_SUPABASE_URL` / `VITE_SUPABASE_ANON_KEY`
  desde variables de entorno — pendiente de apuntar a un `.env.local`
  real con las credenciales del proyecto "TekoNex".

## TODO pendiente (intención, no implementado aún)

- [ ] `supabase init` (lo hace el equipo, no un agente) para generar
      `config.toml` y el resto del andamiaje del CLI, y alinear el
      historial de migraciones local con lo ya aplicado remoto.
- [ ] Edge Functions en `functions/` para: alta de paciente, estructurar
      diagnóstico, estructurar y validar prescripción, armar resumen
      clínico, disparar webhook a n8n.
- [ ] Configurar secrets de Supabase: key del LLM, URL del webhook de n8n.
- [ ] Configurar Auth para login del profesional (el vínculo
      `practitioners.user_id -> auth.users` ya existe, falta habilitar
      el provider y el flujo de login).
- [ ] Configurar Storage para PDFs de recetas/estudios.
