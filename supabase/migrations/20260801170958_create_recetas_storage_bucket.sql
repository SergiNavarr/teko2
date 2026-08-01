-- Bucket publico para los PDFs de recetas generados por create-prescription.
-- Publico a proposito: n8n y WhatsApp necesitan poder bajar el archivo por
-- URL directa sin autenticacion. El nombre del archivo (uuid del
-- medication_request) no es adivinable, ese es el nivel de proteccion
-- aceptado para el hackathon.
insert into storage.buckets (id, name, public)
values ('recetas', 'recetas', true)
on conflict (id) do nothing;
