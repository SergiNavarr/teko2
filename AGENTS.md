# AGENTS.md — TekoNex (Grupo 22)

Reglas para agentes de consola (Claude Code, OpenCode) trabajando en este repo.
Contexto completo del proyecto: [PROJECT_CONTEXT.md](./PROJECT_CONTEXT.md).

## Qué es esto

TekoNex: historia clínica unificada del paciente. Un médico diagnostica y
prescribe en lenguaje natural, la IA lo estructura a FHIR, se valida contra
alergias/medicación activa, y otro médico sin acceso previo puede ver el
resumen del paciente por DNI. Hackathon, camino feliz únicamente.

## Regla #0: ¿esto aparece en el demo?

Si no aparece en el recorrido del demo (ver PROJECT_CONTEXT.md), no se
construye. No hay tiempo para nada que no sea el camino feliz.

## Invariantes (no romper)

- **Toda la lógica vive en Supabase Edge Functions** (TypeScript/Deno). El
  front NO mete lógica clínica ni de negocio.
- **Lecturas simples** → el front va directo a Supabase con su cliente JS.
  **Escrituras con lógica** (crear prescripción validada, dar de alta
  paciente, armar resumen, etc.) → siempre pasan por una Edge Function.
- Nadie escribe la misma tabla desde dos lados (o es el front por lectura
  directa, o es una Edge Function; no ambos para la misma escritura).
- La API key del LLM (Gemini) vive solo en variables de entorno de Supabase.
  Nunca en el front, nunca hardcodeada.
- El webhook a n8n lo dispara una Edge Function, nunca el front.

## Modelo de datos

Patrón único en todas las tablas: columnas "reales" para buscar/filtrar +
una columna `resource` JSONB con el recurso FHIR completo.

- Las columnas encuentran (WHERE, índices, FKs).
- El JSONB entrega (se devuelve tal cual al front).
- **El JSON FHIR nunca se traduce.** La IA lo produce, se guarda tal cual,
  se lee tal cual. No armar mappers ni DTOs intermedios que lo transformen.

Toda tabla: `id uuid PK`, `resource jsonb not null`, `created_at timestamptz`.
Detalle de tablas núcleo y semilla en PROJECT_CONTEXT.md.

## Contratos FHIR

Los contratos de datos entre piezas (front ↔ Edge Function ↔ BD) son JSON
con forma FHIR (Patient, Condition, MedicationRequest, AllergyIntolerance).
Se congelan al inicio del desarrollo — programar contra esa forma fija, no
renegociarla a mitad de camino.

No hay validación de esquema FHIR estricta en la base de datos. La forma la
garantizan la IA + las Edge Functions, no un constraint de Postgres.

## No sobre-arquitecturar

- Cada cosa que se agrega tiene que ahorrar tiempo HOY, no "por si después".
- No crear abstracciones, capas o servicios genéricos para casos que no
  están en el demo.
- Lo que está en "Fuera de scope" en PROJECT_CONTEXT.md no se codea: va en
  el pitch, no en el repo.

## Estructura del repo

Ver la sección "Estructura del repo" en [PROJECT_CONTEXT.md](./PROJECT_CONTEXT.md),
y los `AGENTS.md` de cada carpeta (`/frontend`, `/supabase`) para reglas
específicas de esa capa.
