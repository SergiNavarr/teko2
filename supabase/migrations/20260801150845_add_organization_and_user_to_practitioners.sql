-- Multi-tenant, paso 2: practitioners es dato operativo de la institución
-- (candidato a aislarse por tenant). organization_id vincula al
-- profesional con su institución. user_id es el prerrequisito real para
-- poder resolver, a futuro, "a qué organización pertenece el usuario
-- logueado" en una policy RLS -- hoy no había ningún vínculo entre
-- practitioners y auth.users.
alter table public.practitioners
  add column organization_id uuid references public.organizations(id),
  add column user_id uuid references auth.users(id);

create index practitioners_organization_id_idx on public.practitioners(organization_id);
create index practitioners_user_id_idx on public.practitioners(user_id);
