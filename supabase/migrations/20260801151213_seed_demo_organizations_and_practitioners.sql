-- Multi-tenant, paso 4 (seed): 2 organizaciones de prueba + un
-- practitioner de ejemplo en cada una, para poder demostrar/probar el
-- modelo multi-tenant sin tocar el camino feliz del demo (RLS de
-- patients/tablas clinicas sigue sin filtrar por organization_id).
insert into public.organizations (id, name, type) values
  ('11111111-1111-1111-1111-111111111111', 'Hospital Central', 'hospital'),
  ('22222222-2222-2222-2222-222222222222', 'Clinica del Parque', 'clinica');

insert into public.practitioners (id, organization_id, resource) values
  (
    'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa',
    '11111111-1111-1111-1111-111111111111',
    '{"resourceType":"Practitioner","name":[{"text":"Dra. Ana Gomez"}]}'::jsonb
  ),
  (
    'bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb',
    '22222222-2222-2222-2222-222222222222',
    '{"resourceType":"Practitioner","name":[{"text":"Dr. Bruno Silva"}]}'::jsonb
  );
