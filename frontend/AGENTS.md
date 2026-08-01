# AGENTS.md — /frontend

Vue 3 + Vite, desplegado en AWS Amplify. Reglas específicas del front.
Ver también el [AGENTS.md de la raíz](../AGENTS.md) para los invariantes
generales del proyecto.

## Separación por roles

Un solo proyecto Vue, separado por roles dentro de `src/views/`:

- `views/professional/` — flujo del médico: alta de paciente, diagnóstico,
  prescripción, resumen del paciente (incluye el "salto de institución").
- `views/patient/` — lo que ve/recibe el paciente (si aplica en el demo;
  gran parte de la interacción con el paciente es por WhatsApp vía n8n,
  no por esta app).

No mezclar componentes/lógica de un rol dentro del otro.

## Lecturas vs. escrituras

- **Lectura simple** (traer datos para mostrar) → cliente de Supabase
  directo desde `src/lib/`.
- **Escritura con lógica clínica** (estructurar diagnóstico/prescripción,
  validar alergias, armar resumen) → llamar a la Edge Function
  correspondiente en `/supabase/functions/`. El front nunca reimplementa
  esa lógica ni la duplica localmente.
- El front nunca llama al LLM directamente ni maneja su API key.

## TODO pendiente (intención, no implementado aún)

- [ ] `npm create vite@latest` (o equivalente) para inicializar el proyecto
      Vue 3 + Vite real. Esta carpeta hoy solo tiene la estructura de
      carpetas objetivo, sin `package.json` ni dependencias.
- [ ] Instalar y configurar `vue-router` en `src/router/`.
- [ ] Instalar `@supabase/supabase-js` y armar el cliente en `src/lib/`.
- [ ] Definir la estructura real de rutas/vistas por rol dentro de
      `views/professional/` y `views/patient/`.
- [ ] Configurar variables de entorno del front (URL y anon key de
      Supabase) — nunca la service role key, nunca la key del LLM.
- [ ] Configurar el deploy en AWS Amplify.
