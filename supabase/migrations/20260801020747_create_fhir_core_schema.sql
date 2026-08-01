-- Esquema núcleo FHIR (patients, practitioners, medication_requests,
-- allergy_intolerances, conditions, observations, document_references).
-- Este archivo versiona en el repo el esquema que ya estaba aplicado
-- directamente en el proyecto remoto de Supabase (migración
-- 20260801020747_create_fhir_core_schema); no se re-ejecuta contra esa
-- base, solo documenta el estado real para que quede en git.

create table if not exists public.patients (
  id uuid primary key default gen_random_uuid(),
  dni text not null unique,
  resource jsonb not null,
  created_at timestamptz default now()
);

create table if not exists public.practitioners (
  id uuid primary key default gen_random_uuid(),
  resource jsonb not null,
  created_at timestamptz default now()
);

create table if not exists public.medication_requests (
  id uuid primary key default gen_random_uuid(),
  patient_id uuid references public.patients(id),
  practitioner_id uuid references public.practitioners(id),
  status text,
  resource jsonb not null,
  created_at timestamptz default now()
);
create index if not exists medication_requests_patient_id_idx on public.medication_requests(patient_id);

create table if not exists public.allergy_intolerances (
  id uuid primary key default gen_random_uuid(),
  patient_id uuid references public.patients(id),
  criticality text,
  resource jsonb not null,
  created_at timestamptz default now()
);
create index if not exists allergy_intolerances_patient_id_idx on public.allergy_intolerances(patient_id);

create table if not exists public.conditions (
  id uuid primary key default gen_random_uuid(),
  patient_id uuid references public.patients(id),
  clinical_status text,
  resource jsonb not null,
  created_at timestamptz default now()
);
create index if not exists conditions_patient_id_idx on public.conditions(patient_id);

create table if not exists public.observations (
  id uuid primary key default gen_random_uuid(),
  patient_id uuid references public.patients(id),
  code text,
  effective_date timestamptz,
  resource jsonb not null,
  created_at timestamptz default now()
);
create index if not exists observations_patient_id_idx on public.observations(patient_id);

create table if not exists public.document_references (
  id uuid primary key default gen_random_uuid(),
  patient_id uuid references public.patients(id),
  doc_type text,
  file_url text,
  resource jsonb not null,
  created_at timestamptz default now()
);
create index if not exists document_references_patient_id_idx on public.document_references(patient_id);

-- RLS: habilitado en las 7 tablas núcleo. Única policy: lectura completa
-- para cualquier usuario autenticado (sin aislar por institución). Esto
-- es lo que hoy sostiene el "salto de institución" del demo: un
-- profesional autenticado ve la historia de cualquier paciente sin
-- comunicación previa entre instituciones.
alter table public.patients enable row level security;
alter table public.practitioners enable row level security;
alter table public.medication_requests enable row level security;
alter table public.allergy_intolerances enable row level security;
alter table public.conditions enable row level security;
alter table public.observations enable row level security;
alter table public.document_references enable row level security;

create policy authenticated_read on public.patients for select to authenticated using (true);
create policy authenticated_read on public.practitioners for select to authenticated using (true);
create policy authenticated_read on public.medication_requests for select to authenticated using (true);
create policy authenticated_read on public.allergy_intolerances for select to authenticated using (true);
create policy authenticated_read on public.conditions for select to authenticated using (true);
create policy authenticated_read on public.observations for select to authenticated using (true);
create policy authenticated_read on public.document_references for select to authenticated using (true);
