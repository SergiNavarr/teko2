-- Multi-tenant, paso 3: organization_id como PROCEDENCIA en las tablas
-- clinicas. Estas tablas son transversales al paciente (conditions,
-- medication_requests, allergy_intolerances, observations,
-- document_references): la historia clinica cruza instituciones bajo
-- consentimiento del paciente, no se aisla por tenant.
--
-- organization_id aqui es solo metadata de procedencia (que institucion
-- registro el recurso). NUNCA se usa como filtro en policies de SELECT:
-- el paciente y su historia son transversales a las instituciones.
alter table public.conditions add column organization_id uuid references public.organizations(id);
alter table public.medication_requests add column organization_id uuid references public.organizations(id);
alter table public.allergy_intolerances add column organization_id uuid references public.organizations(id);
alter table public.observations add column organization_id uuid references public.organizations(id);
alter table public.document_references add column organization_id uuid references public.organizations(id);

comment on column public.conditions.organization_id is 'Procedencia: institucion que registro el recurso. NO usar como filtro de acceso (la historia es transversal al paciente).';
comment on column public.medication_requests.organization_id is 'Procedencia: institucion que registro el recurso. NO usar como filtro de acceso (la historia es transversal al paciente).';
comment on column public.allergy_intolerances.organization_id is 'Procedencia: institucion que registro el recurso. NO usar como filtro de acceso (la historia es transversal al paciente).';
comment on column public.observations.organization_id is 'Procedencia: institucion que registro el recurso. NO usar como filtro de acceso (la historia es transversal al paciente).';
comment on column public.document_references.organization_id is 'Procedencia: institucion que registro el recurso. NO usar como filtro de acceso (la historia es transversal al paciente).';
