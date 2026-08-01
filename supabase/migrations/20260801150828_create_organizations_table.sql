-- Multi-tenant, paso 1: tabla de instituciones (organizations).
-- El tenant es la institución, no el paciente ni su historia clínica.
create table public.organizations (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  type text,
  created_at timestamptz default now()
);

alter table public.organizations enable row level security;

create policy authenticated_read on public.organizations for select to authenticated using (true);
