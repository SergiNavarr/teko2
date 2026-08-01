# frontend — TekoNex

Vue 3 + Vite. Ver reglas de desarrollo en [AGENTS.md](./AGENTS.md) y el
contexto general del proyecto en [PROJECT_CONTEXT.md](../PROJECT_CONTEXT.md).

## Estado actual

Proyecto Vite + Vue 3 inicializado con Vue Router (`vue-router`) y cliente de Supabase (`@supabase/supabase-js`).

## Cómo levantar el proyecto

```bash
# 1. Posicionarse en la carpeta frontend
cd frontend

# 2. Instalar dependencias
npm install

# 3. Levantar servidor de desarrollo
npm run dev

# 4. Compilar para producción (opcional)
npm run build
```

## Variables de entorno

Copiar `.env.example` a `.env.local` y configurar los valores de Supabase proporcionados por el equipo de backend:

```bash
cp .env.example .env.local
```

Contenido necesario en `.env.local`:
- `VITE_SUPABASE_URL`: URL del proyecto de Supabase
- `VITE_SUPABASE_ANON_KEY`: Anon / public key del proyecto

> **Importante**: NUNCA colocar acá la `service_role` key ni la API Key del LLM (Gemini). Esas claves viven únicamente en las variables de entorno de Supabase Edge Functions.
