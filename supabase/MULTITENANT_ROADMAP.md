# Multi-tenant — roadmap de producción (NO implementado a propósito)

> Contexto: este documento registra las decisiones tomadas al evaluar
> incorporar arquitectura multi-tenant (institución = tenant) sobre el
> esquema del hackathon. El análisis completo y la propuesta están en
> el historial de conversación con el asistente; acá queda solo lo
> accionable: qué se aplicó y qué se dejó fuera, y por qué.

## Invariante central del proyecto

El tenant es la institución (`organizations`). La historia clínica es
del paciente, no del tenant. Un médico de una institución debe poder
ver la historia de un paciente atendido en otra institución — ese es
el diferencial del producto ("salto de institución" del demo). Ninguna
decisión de multi-tenant puede romper esto.

## Aplicado (pasos 0-5, bajo riesgo)

- Tabla `organizations` (`id`, `name`, `type`, `created_at`).
- `practitioners.organization_id` — el profesional pertenece a una
  institución (dato operativo, aislable por tenant).
- `practitioners.user_id -> auth.users(id)` — prerrequisito real para
  cualquier RLS futura basada en organización: antes de esto no existía
  ningún vínculo entre una sesión de Auth y un practitioner/organización.
- `organization_id` en `conditions`, `medication_requests`,
  `allergy_intolerances`, `observations`, `document_references` —
  **solo como procedencia** (qué institución registró el recurso).
  **Nunca se usa como filtro en una policy de `SELECT`.**
- Seed de 2 organizaciones + un practitioner de prueba en cada una.
- **Ninguna policy RLS existente fue modificada.** `patients` y las 5
  tablas clínicas siguen con `authenticated_read: USING (true)` —
  cualquier profesional autenticado ve cualquier paciente, sin importar
  la institución. Esto es intencional: es lo que sostiene el demo hoy.

## Frenado a propósito — TODO de producción

### 1. RLS scoped por organización (en `practitioners` u otras tablas operativas)

No implementado. Requeriría una función tipo `get_my_organization_id()`
que resuelva la organización del usuario autenticado vía
`practitioners.user_id = auth.uid()`, y policies `USING (organization_id
= get_my_organization_id())`.

**Por qué se frena:** una policy `USING` mal escrita puede dejar a todos
los profesionales sin ver nada, o sin querer exponer todo. El costo de
un error acá, con el tiempo de un hackathon, es mayor que el beneficio
— no aporta al camino feliz del demo (nadie necesita ver "solo mis
colegas" en la demo).

**Cuándo hacerlo:** cuando haya Auth de profesional realmente
configurado (login) y tiempo para probar la policy en un entorno
aparte antes de tocar la base del demo.

### 2. Consentimiento paciente → institución/profesional, con enforcement

No implementado ninguna tabla de consentimiento ni policy que la
consulte. Modelo propuesto a futuro:

```
patient_consents
  id               uuid pk
  patient_id       uuid references patients(id)
  organization_id  uuid references organizations(id)
  status           text        -- 'granted' | 'revoked'
  granted_at       timestamptz
  revoked_at       timestamptz null
```

**Por qué se frena:** hoy el "momento wow" del demo (segundo médico, sin
comunicación previa, ve el resumen en 15 segundos) funciona *porque no
hay ninguna barrera de consentimiento* — es acceso abierto entre
profesionales autenticados. Agregar un gate de consentimiento con
enforcement real en RLS, si tiene un solo error, apaga exactamente ese
momento en vivo. Es además el tipo de control que la Ley 26.529 exige
en un producto real, pero eso ya está marcado como fuera de scope del
hackathon en `PROJECT_CONTEXT.md`.

**Cuándo hacerlo:** como trabajo de producción post-hackathon, junto
con la reconstrucción del historial pasado y demás ítems ya listados
en "Fuera de scope" de `PROJECT_CONTEXT.md`.
