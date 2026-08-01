# n8n — TekoNex

n8n es un **servicio externo**: corre en un VPS propio del equipo, fuera de
este repo. No hay código de n8n para "levantar" acá.

## Qué guarda esta carpeta

Esta carpeta es un **backup de exports** de los workflows de n8n (JSON
exportado desde la UI de n8n), para no depender únicamente del VPS como
única fuente de verdad. No es código ejecutable ni se despliega desde acá.

> TODO: a medida que se arme cada workflow en el VPS, exportarlo como JSON
> y guardarlo en esta carpeta (ej. `receta-whatsapp.json`,
> `consulta-historial.json`).

## Workflows

- **Salida de receta por WhatsApp (PDF)** — [primordial, es parte del
  camino feliz del demo]. Recibe el webhook disparado por una Edge Function
  de Supabase cuando se prescribe, genera/envía el PDF de la receta (con QR
  verificable) al paciente por WhatsApp vía Meta Cloud API.
- **Consulta de historial por WhatsApp por comandos** — [bonus, fuera del
  camino feliz principal]. Permite al paciente consultar su historial por
  comandos de WhatsApp.

## Cómo se dispara

El webhook hacia n8n lo dispara **siempre una Edge Function de Supabase**,
nunca el front directamente. Ver
[/supabase/AGENTS.md](../supabase/AGENTS.md).

## Estado actual

> TODO: documentar acá la URL del webhook (o dónde vive esa config), y
> credenciales/acceso al VPS una vez que estén definidas. No commitear
> tokens de Meta Cloud API ni credenciales del VPS en este repo.
