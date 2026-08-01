# PROJECT_CONTEXT.md
> Brief del proyecto. Contiene las decisiones ya tomadas por el
> equipo. Es el insumo para generar README, AGENTS.md y la
> estructura del repo. NO es documentación final.

## Qué es el proyecto
TekoNex — app de historia clínica unificada del paciente para un
hackathon de salud + IA. El profesional da de alta al paciente (por
DNI manual), registra el diagnóstico y prescribe en lenguaje
natural; el sistema estructura eso con IA y valida alergias e
interacciones en el momento. Cada consulta construye la historia
clínica unificada del paciente.

Diferencial central (el "momento wow" del demo): un segundo médico,
de otra institución que NUNCA se comunicó con la primera, ingresa el
DNI y ve en 15 segundos el resumen clínico del paciente generado por
IA. La receta le llega al paciente por WhatsApp en PDF, aunque no
tenga la app. La consolidación ocurre EN EL PACIENTE, no entre
instituciones.

## El recorrido del demo (camino feliz — esto es lo que se construye)
1. El médico ingresa el DNI del paciente (manual) -> lo identifica o
   lo da de alta.
2. El médico registra el diagnóstico en texto libre -> la IA lo
   estructura a un recurso Condition.
3. El médico prescribe en texto libre ("amoxicilina 500 cada 8h por
   7 días") -> la IA lo estructura a un MedicationRequest.
4. Al prescribir, el sistema valida contra alergias y medicación
   activa del paciente -> alerta si hay conflicto.
5. SALTO DE INSTITUCIÓN: otro médico, sin acceso previo, ingresa el
   DNI y ve el resumen clínico generado por IA (diagnósticos,
   medicación activa, alergias, últimos estudios).
6. La receta llega al WhatsApp del paciente en PDF con QR
   verificable.

## Contexto del desarrollo
- Hackathon, pocas horas de desarrollo, 5 personas.
- Agentes de consola: Claude Code y OpenCode.
- Prioridad absoluta: el camino feliz del demo. Lo que no aparece en
  el demo, NO se construye.
- Regla mental para todos: "¿esto aparece en el demo?" Si no, no se
  toca hasta que lo del demo funcione.

## Stack
- Front: Vue 3 + Vite (prototipado con Stitch), desplegado en AWS
  Amplify. Un solo proyecto separado por roles (médico A / médico B
  / paciente).
- Backend + BD: Supabase COMPLETO.
  - Postgres + JSONB: almacenamiento de los recursos FHIR.
  - Auth: login del profesional.
  - Storage: archivos (PDFs de recetas, estudios).
  - Edge Functions (TypeScript/Deno): TODA la lógica — estructurar
    diagnóstico y prescripción con el LLM, validar alergias, armar
    el resumen clínico, disparar el webhook a n8n.
  - NO hay backend .NET ni ningún otro servidor propio.
- IA: LLM (Gemini vía API key de Google AI Studio). Se invoca SOLO
  desde Edge Functions, nunca desde el front (para no exponer la
  key). Usos: (a) texto -> recurso FHIR, (b) síntesis del resumen.
- n8n: corre en un VPS propio (NO está en este repo). Workflows:
  salida de receta por WhatsApp (Meta Cloud API) [primordial], y
  consulta de historial por WhatsApp por comandos [bonus]. El
  webhook a n8n lo dispara una Edge Function.

## Modelo de datos
Patrón único para todas las tablas: unas columnas "reales" para
buscar/filtrar + una columna `resource` JSONB con el recurso FHIR
entero. Las columnas encuentran; el JSONB entrega. El JSON FHIR
nunca se traduce, solo se mueve (la IA lo produce, se guarda tal
cual, se devuelve tal cual).

Tablas núcleo (el demo):
- patients          (col: dni)                -> recurso Patient
- practitioners                               -> recurso Practitioner
- medication_requests (col: patient_id, status) -> MedicationRequest
- allergy_intolerances (col: patient_id, criticality) -> AllergyIntolerance
- conditions        (col: patient_id, clinical_status) -> Condition

Tablas semilla/roadmap (se SIEMBRAN como dato, no se construye su
flujo de carga):
- observations       (col: patient_id, code, effective_date) -> Observation
- document_references (col: patient_id, doc_type, file_url)   -> DocumentReference

Todas: id uuid PK, resource jsonb not null, created_at timestamptz.
Referencias entre recursos por FK (patient_id) y por reference FHIR
dentro del resource.

## Reglas del equipo (invariantes — no romper)
- TODA la lógica vive en Edge Functions de Supabase. El front NO
  mete lógica clínica.
- Escrituras con lógica (crear prescripción validada, etc.) -> pasan
  por Edge Functions. Lecturas simples -> el front puede ir directo
  a Supabase vía su cliente JS.
- Nadie escribe la misma tabla desde dos lados.
- La API key del LLM vive solo en Edge Functions (variables de
  entorno de Supabase), nunca en el front.
- Contratos de datos entre piezas = JSON con forma FHIR, congelados
  al inicio. Programar contra esos contratos fijos.
- No sobre-arquitecturar. Cada cosa que se agrega tiene que ahorrar
  tiempo HOY.
- No validación de esquema FHIR estricta en la BD. La forma la
  garantizan la IA + las Edge Functions.
- Git: rama por persona, merges seguidos.

## Estructura del repo

```
/                     # README.md de los organizadores (no se toca).
                      # Doc del equipo en docs/SETUP.md.
AGENTS.md             # reglas/invariantes del proyecto para agentes
PROJECT_CONTEXT.md    # este archivo

docs/
  SETUP.md            # README del equipo: overview, stack, cómo levantar cada pieza

frontend/             # Vue 3 + Vite, desplegado en AWS Amplify
  README.md           # cómo levantar el front
  AGENTS.md           # reglas del front (roles, lecturas vs escrituras)
  src/
    views/
      professional/   # flujo del médico (alta, diagnóstico, prescripción, resumen)
      patient/        # vistas del paciente (si aplica; grueso va por WhatsApp/n8n)
    router/           # TODO: vue-router (no inicializado aún)
    lib/              # TODO: cliente de Supabase (no inicializado aún)
    components/       # componentes compartidos
  # TODO: proyecto Vite sin inicializar (sin package.json todavía)

supabase/              # backend completo — TODA la lógica vive acá
  AGENTS.md            # reglas: único lugar que escribe con lógica en la BD
  functions/           # Edge Functions (TypeScript/Deno)
  migrations/          # esquema SQL de las tablas núcleo
  # TODO: sin `supabase init` corrido todavía (sin config.toml)

n8n/                   # NO corre acá — servicio externo en VPS propio
  README.md            # documenta workflows + esta carpeta como backup de exports
```

Estructura creada como andamiaje inicial (carpetas + placeholders); la
inicialización real de Supabase (`supabase init`) y de Vite (`npm create
vite@latest`) las hace el equipo, no un agente.

## Fuera de scope (roadmap, NO se codea — va en el pitch)
Reconstrucción del historial pasado (entrevista IA, ingesta en lote,
solicitudes legales por Ley 26.529), firma digital real del
profesional, cifrado y permisos serios, integración con
ReNaPDiS/obras sociales, flujo de carga de estudios, WhatsApp Cloud
API oficial de Meta (se usa lo que ya está montado en el VPS).
