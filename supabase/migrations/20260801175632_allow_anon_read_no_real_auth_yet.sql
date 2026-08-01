-- Decision del equipo: para el hackathon NO se implementa Auth real de
-- profesional (se usa un selector de doctor hardcodeado con los
-- practitioners seedeados). El front hace lecturas simples con la
-- anon key, que NO satisface "TO authenticated". Sin este cambio
-- ninguna lectura directa del front funciona. Se amplia la policy
-- existente (mismo USING(true), mismo alcance) a incluir 'anon'.
alter policy authenticated_read on public.patients to authenticated, anon;
alter policy authenticated_read on public.practitioners to authenticated, anon;
alter policy authenticated_read on public.medication_requests to authenticated, anon;
alter policy authenticated_read on public.allergy_intolerances to authenticated, anon;
alter policy authenticated_read on public.conditions to authenticated, anon;
alter policy authenticated_read on public.observations to authenticated, anon;
alter policy authenticated_read on public.document_references to authenticated, anon;
alter policy authenticated_read on public.organizations to authenticated, anon;
