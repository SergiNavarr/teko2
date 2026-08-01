-- Dataset de demo: 7 pacientes clinicamente coherentes, con recursos
-- repartidos entre las 2 organizations seedeadas (Hospital Central /
-- Clinica del Parque) via organization_id de PROCEDENCIA -- nunca se
-- usa como filtro de lectura, es metadata para mostrar de donde vino
-- cada dato (el "salto de institucion").
--
-- Practitioners existentes: aaaaaaaa... Dra. Ana Gomez (Hospital
-- Central), bbbbbbbb... Dr. Bruno Silva (Clinica del Parque).
-- Organizations existentes: 11111111... Hospital Central,
-- 22222222... Clinica del Parque.
--
-- identifier.system de Patient = "DNI" (verificado contra
-- supabase/functions/create-patient/index.ts, no supuesto).

-- ============================================================
-- Paciente 1 (ESTRELLA): Maria Fernanda Rodriguez -- DNI 22345678
-- Cronica polimedicada, recursos cruzados entre ambas instituciones.
-- ============================================================
insert into public.patients (id, dni, resource) values (
  'd1000000-0000-0000-0000-000000000001', '22345678',
  '{"resourceType":"Patient","identifier":[{"system":"DNI","value":"22345678"}],"name":[{"text":"Maria Fernanda Rodriguez"}],"birthDate":"1968-03-14","gender":"female","telecom":[{"system":"phone","value":"+5493794100001","use":"mobile"}]}'::jsonb
);

insert into public.conditions (patient_id, clinical_status, resource, organization_id) values
('d1000000-0000-0000-0000-000000000001', 'active',
 '{"resourceType":"Condition","clinicalStatus":{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/condition-clinical","code":"active","display":"Active"}]},"verificationStatus":{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/condition-ver-status","code":"confirmed"}]},"category":[{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/condition-category","code":"problem-list-item"}]}],"code":{"coding":[{"system":"http://hl7.org/fhir/sid/icd-10","code":"E11","display":"Type 2 diabetes mellitus"}],"text":"Diabetes Mellitus tipo 2"},"subject":{"reference":"Patient/d1000000-0000-0000-0000-000000000001"},"onsetDateTime":"2019-05-10"}'::jsonb,
 '11111111-1111-1111-1111-111111111111'),
('d1000000-0000-0000-0000-000000000001', 'active',
 '{"resourceType":"Condition","clinicalStatus":{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/condition-clinical","code":"active","display":"Active"}]},"verificationStatus":{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/condition-ver-status","code":"confirmed"}]},"category":[{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/condition-category","code":"problem-list-item"}]}],"code":{"coding":[{"system":"http://hl7.org/fhir/sid/icd-10","code":"I10","display":"Essential hypertension"}],"text":"Hipertension arterial esencial"},"subject":{"reference":"Patient/d1000000-0000-0000-0000-000000000001"},"onsetDateTime":"2018-02-20"}'::jsonb,
 '11111111-1111-1111-1111-111111111111'),
('d1000000-0000-0000-0000-000000000001', 'active',
 '{"resourceType":"Condition","clinicalStatus":{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/condition-clinical","code":"active","display":"Active"}]},"verificationStatus":{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/condition-ver-status","code":"confirmed"}]},"category":[{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/condition-category","code":"problem-list-item"}]}],"code":{"coding":[{"system":"http://hl7.org/fhir/sid/icd-10","code":"E78.5","display":"Dyslipidemia"}],"text":"Dislipidemia"},"subject":{"reference":"Patient/d1000000-0000-0000-0000-000000000001"},"onsetDateTime":"2020-08-15"}'::jsonb,
 '22222222-2222-2222-2222-222222222222');

insert into public.allergy_intolerances (patient_id, criticality, resource, organization_id) values
('d1000000-0000-0000-0000-000000000001', 'high',
 '{"resourceType":"AllergyIntolerance","clinicalStatus":{"coding":[{"code":"active"}]},"criticality":"high","code":{"coding":[{"system":"http://snomed.info/sct","code":"293586001","display":"Non-steroidal anti-inflammatory drug allergy"}],"text":"AINEs (Ibuprofeno)"},"patient":{"reference":"Patient/d1000000-0000-0000-0000-000000000001"},"reaction":[{"manifestation":[{"text":"Broncoespasmo"}],"severity":"severe"}]}'::jsonb,
 '11111111-1111-1111-1111-111111111111');

insert into public.medication_requests (patient_id, practitioner_id, status, resource, organization_id) values
('d1000000-0000-0000-0000-000000000001', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', 'active',
 '{"resourceType":"MedicationRequest","status":"active","intent":"order","medicationCodeableConcept":{"text":"Metformina","coding":[{"system":"http://www.nlm.nih.gov/research/umls/rxnorm","code":"6809","display":"Metformin"}]},"subject":{"reference":"Patient/d1000000-0000-0000-0000-000000000001"},"dosageInstruction":[{"text":"850 mg cada 12 horas","timing":{"repeat":{"frequency":2,"period":1,"periodUnit":"d"}},"doseQuantity":{"value":850,"unit":"mg","system":"http://unitsofmeasure.org","code":"mg"}}],"authoredOn":"2024-01-10"}'::jsonb,
 '11111111-1111-1111-1111-111111111111'),
('d1000000-0000-0000-0000-000000000001', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', 'active',
 '{"resourceType":"MedicationRequest","status":"active","intent":"order","medicationCodeableConcept":{"text":"Enalapril","coding":[{"system":"http://www.nlm.nih.gov/research/umls/rxnorm","code":"3827","display":"Enalapril"}]},"subject":{"reference":"Patient/d1000000-0000-0000-0000-000000000001"},"dosageInstruction":[{"text":"10 mg cada 24 horas","timing":{"repeat":{"frequency":1,"period":1,"periodUnit":"d"}},"doseQuantity":{"value":10,"unit":"mg","system":"http://unitsofmeasure.org","code":"mg"}}],"authoredOn":"2023-11-05"}'::jsonb,
 '11111111-1111-1111-1111-111111111111'),
('d1000000-0000-0000-0000-000000000001', 'bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb', 'active',
 '{"resourceType":"MedicationRequest","status":"active","intent":"order","medicationCodeableConcept":{"text":"Atorvastatina","coding":[{"system":"http://www.nlm.nih.gov/research/umls/rxnorm","code":"83367","display":"Atorvastatin"}]},"subject":{"reference":"Patient/d1000000-0000-0000-0000-000000000001"},"dosageInstruction":[{"text":"20 mg por la noche","timing":{"repeat":{"frequency":1,"period":1,"periodUnit":"d"}},"doseQuantity":{"value":20,"unit":"mg","system":"http://unitsofmeasure.org","code":"mg"}}],"authoredOn":"2020-09-01"}'::jsonb,
 '22222222-2222-2222-2222-222222222222');

insert into public.observations (patient_id, code, effective_date, resource, organization_id) values
('d1000000-0000-0000-0000-000000000001', 'hba1c', '2026-07-01',
 '{"resourceType":"Observation","status":"final","code":{"coding":[{"system":"http://loinc.org","code":"4548-4","display":"Hemoglobin A1c"}],"text":"Hemoglobina glicosilada (HbA1c)"},"subject":{"reference":"Patient/d1000000-0000-0000-0000-000000000001"},"effectiveDateTime":"2026-07-01","valueQuantity":{"value":8.2,"unit":"%","system":"http://unitsofmeasure.org","code":"%"},"referenceRange":[{"low":{"value":4.0,"unit":"%"},"high":{"value":5.6,"unit":"%"},"text":"Normal: 4.0-5.6%"}],"interpretation":[{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/v3-ObservationInterpretation","code":"H","display":"High"}]}]}'::jsonb,
 '11111111-1111-1111-1111-111111111111'),
('d1000000-0000-0000-0000-000000000001', 'ldl', '2026-07-15',
 '{"resourceType":"Observation","status":"final","code":{"coding":[{"system":"http://loinc.org","code":"18262-6","display":"LDL Cholesterol"}],"text":"Colesterol LDL"},"subject":{"reference":"Patient/d1000000-0000-0000-0000-000000000001"},"effectiveDateTime":"2026-07-15","valueQuantity":{"value":165,"unit":"mg/dL","system":"http://unitsofmeasure.org","code":"mg/dL"},"referenceRange":[{"high":{"value":100,"unit":"mg/dL"},"text":"Normal: <100 mg/dL"}],"interpretation":[{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/v3-ObservationInterpretation","code":"H","display":"High"}]}]}'::jsonb,
 '22222222-2222-2222-2222-222222222222'),
('d1000000-0000-0000-0000-000000000001', 'blood-pressure', '2026-07-20',
 '{"resourceType":"Observation","status":"final","code":{"coding":[{"system":"http://loinc.org","code":"85354-9","display":"Blood pressure panel"}],"text":"Presion arterial"},"subject":{"reference":"Patient/d1000000-0000-0000-0000-000000000001"},"effectiveDateTime":"2026-07-20","component":[{"code":{"text":"Sistolica"},"valueQuantity":{"value":148,"unit":"mmHg"}},{"code":{"text":"Diastolica"},"valueQuantity":{"value":94,"unit":"mmHg"}}],"interpretation":[{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/v3-ObservationInterpretation","code":"H","display":"High"}]}]}'::jsonb,
 '11111111-1111-1111-1111-111111111111');

insert into public.document_references (patient_id, doc_type, file_url, resource, organization_id) values
('d1000000-0000-0000-0000-000000000001', 'ekg', 'https://placeholder.tekonex.demo/docs/ecg-mfrodriguez.pdf',
 '{"resourceType":"DocumentReference","status":"current","type":{"coding":[{"system":"http://loinc.org","code":"11524-6","display":"EKG study"}],"text":"Electrocardiograma"},"subject":{"reference":"Patient/d1000000-0000-0000-0000-000000000001"},"date":"2026-07-18","content":[{"attachment":{"contentType":"application/pdf","url":"https://placeholder.tekonex.demo/docs/ecg-mfrodriguez.pdf","title":"Electrocardiograma"}}]}'::jsonb,
 '22222222-2222-2222-2222-222222222222');

-- ============================================================
-- Paciente 2 (DEMO PRINCIPAL DE ALERGIA): Lucas Gabriel Ferreyra -- DNI 38456789
-- Faringitis aguda (HC) + alergia critica a Penicilina registrada
-- por la OTRA institucion (CP). Sin medicacion activa a proposito:
-- el conflicto se dispara EN VIVO al prescribir amoxicilina.
-- ============================================================
insert into public.patients (id, dni, resource) values (
  'd1000000-0000-0000-0000-000000000002', '38456789',
  '{"resourceType":"Patient","identifier":[{"system":"DNI","value":"38456789"}],"name":[{"text":"Lucas Gabriel Ferreyra"}],"birthDate":"1997-06-22","gender":"male","telecom":[{"system":"phone","value":"+5493794100002","use":"mobile"}]}'::jsonb
);

insert into public.conditions (patient_id, clinical_status, resource, organization_id) values
('d1000000-0000-0000-0000-000000000002', 'active',
 '{"resourceType":"Condition","clinicalStatus":{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/condition-clinical","code":"active","display":"Active"}]},"verificationStatus":{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/condition-ver-status","code":"confirmed"}]},"category":[{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/condition-category","code":"encounter-diagnosis"}]}],"code":{"coding":[{"system":"http://loinc.org","code":"90780-5","display":"Pharyngitis"}],"text":"Faringitis aguda"},"subject":{"reference":"Patient/d1000000-0000-0000-0000-000000000002"},"onsetDateTime":"2026-07-28"}'::jsonb,
 '11111111-1111-1111-1111-111111111111');

insert into public.allergy_intolerances (patient_id, criticality, resource, organization_id) values
('d1000000-0000-0000-0000-000000000002', 'high',
 '{"resourceType":"AllergyIntolerance","clinicalStatus":{"coding":[{"code":"active"}]},"criticality":"high","code":{"coding":[{"system":"http://snomed.info/sct","code":"764146007","display":"Penicillin allergy"}],"text":"Penicilina"},"patient":{"reference":"Patient/d1000000-0000-0000-0000-000000000002"},"reaction":[{"manifestation":[{"text":"Anafilaxia"}],"severity":"severe"}]}'::jsonb,
 '22222222-2222-2222-2222-222222222222');

-- ============================================================
-- Paciente 3: Sofia Valentina Torres -- DNI 43567890
-- Joven y sana, historia minima (contraste).
-- ============================================================
insert into public.patients (id, dni, resource) values (
  'd1000000-0000-0000-0000-000000000003', '43567890',
  '{"resourceType":"Patient","identifier":[{"system":"DNI","value":"43567890"}],"name":[{"text":"Sofia Valentina Torres"}],"birthDate":"2004-02-09","gender":"female","telecom":[{"system":"phone","value":"+5493794100003","use":"mobile"}]}'::jsonb
);

insert into public.conditions (patient_id, clinical_status, resource, organization_id) values
('d1000000-0000-0000-0000-000000000003', 'resolved',
 '{"resourceType":"Condition","clinicalStatus":{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/condition-clinical","code":"resolved","display":"Resolved"}]},"verificationStatus":{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/condition-ver-status","code":"confirmed"}]},"category":[{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/condition-category","code":"problem-list-item"}]}],"code":{"coding":[{"system":"http://hl7.org/fhir/sid/icd-10","code":"J45","display":"Asthma"}],"text":"Asma bronquial infantil"},"subject":{"reference":"Patient/d1000000-0000-0000-0000-000000000003"},"onsetDateTime":"2010-01-01","abatementDateTime":"2016-01-01"}'::jsonb,
 '11111111-1111-1111-1111-111111111111');

insert into public.observations (patient_id, code, effective_date, resource, organization_id) values
('d1000000-0000-0000-0000-000000000003', 'cbc', '2026-06-01',
 '{"resourceType":"Observation","status":"final","code":{"coding":[{"system":"http://loinc.org","code":"58410-2","display":"CBC panel"}],"text":"Hemograma completo"},"subject":{"reference":"Patient/d1000000-0000-0000-0000-000000000003"},"effectiveDateTime":"2026-06-01","valueString":"Todos los parametros dentro de rango normal.","interpretation":[{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/v3-ObservationInterpretation","code":"N","display":"Normal"}]}]}'::jsonb,
 '11111111-1111-1111-1111-111111111111');

-- ============================================================
-- Paciente 4: Roberto Antonio Gimenez -- DNI 11678901
-- Adulto mayor, multi-condicion, SIN anticoagulante (ver paciente 5).
-- ============================================================
insert into public.patients (id, dni, resource) values (
  'd1000000-0000-0000-0000-000000000004', '11678901',
  '{"resourceType":"Patient","identifier":[{"system":"DNI","value":"11678901"}],"name":[{"text":"Roberto Antonio Gimenez"}],"birthDate":"1950-04-30","gender":"male","telecom":[{"system":"phone","value":"+5493794100004","use":"mobile"}]}'::jsonb
);

insert into public.conditions (patient_id, clinical_status, resource, organization_id) values
('d1000000-0000-0000-0000-000000000004', 'active',
 '{"resourceType":"Condition","clinicalStatus":{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/condition-clinical","code":"active","display":"Active"}]},"verificationStatus":{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/condition-ver-status","code":"confirmed"}]},"category":[{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/condition-category","code":"problem-list-item"}]}],"code":{"coding":[{"system":"http://hl7.org/fhir/sid/icd-10","code":"E03","display":"Hypothyroidism"}],"text":"Hipotiroidismo"},"subject":{"reference":"Patient/d1000000-0000-0000-0000-000000000004"},"onsetDateTime":"2015-03-01"}'::jsonb,
 '11111111-1111-1111-1111-111111111111'),
('d1000000-0000-0000-0000-000000000004', 'active',
 '{"resourceType":"Condition","clinicalStatus":{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/condition-clinical","code":"active","display":"Active"}]},"verificationStatus":{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/condition-ver-status","code":"confirmed"}]},"category":[{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/condition-category","code":"problem-list-item"}]}],"code":{"coding":[{"system":"http://hl7.org/fhir/sid/icd-10","code":"M17","display":"Osteoarthritis of knee"}],"text":"Artrosis de rodilla bilateral"},"subject":{"reference":"Patient/d1000000-0000-0000-0000-000000000004"},"onsetDateTime":"2019-06-01"}'::jsonb,
 '22222222-2222-2222-2222-222222222222'),
('d1000000-0000-0000-0000-000000000004', 'active',
 '{"resourceType":"Condition","clinicalStatus":{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/condition-clinical","code":"active","display":"Active"}]},"verificationStatus":{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/condition-ver-status","code":"confirmed"}]},"category":[{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/condition-category","code":"problem-list-item"}]}],"code":{"coding":[{"system":"http://hl7.org/fhir/sid/icd-10","code":"M81","display":"Osteoporosis"}],"text":"Osteoporosis"},"subject":{"reference":"Patient/d1000000-0000-0000-0000-000000000004"},"onsetDateTime":"2021-09-01"}'::jsonb,
 '22222222-2222-2222-2222-222222222222');

insert into public.medication_requests (patient_id, practitioner_id, status, resource, organization_id) values
('d1000000-0000-0000-0000-000000000004', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', 'active',
 '{"resourceType":"MedicationRequest","status":"active","intent":"order","medicationCodeableConcept":{"text":"Levotiroxina","coding":[{"system":"http://www.nlm.nih.gov/research/umls/rxnorm","code":"10582","display":"Levothyroxine"}]},"subject":{"reference":"Patient/d1000000-0000-0000-0000-000000000004"},"dosageInstruction":[{"text":"75 mcg una vez al dia en ayunas","timing":{"repeat":{"frequency":1,"period":1,"periodUnit":"d"}},"doseQuantity":{"value":75,"unit":"mcg","system":"http://unitsofmeasure.org","code":"ug"}}],"authoredOn":"2015-03-05"}'::jsonb,
 '11111111-1111-1111-1111-111111111111'),
('d1000000-0000-0000-0000-000000000004', 'bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb', 'active',
 '{"resourceType":"MedicationRequest","status":"active","intent":"order","medicationCodeableConcept":{"text":"Calcio + Vitamina D","coding":[{"system":"http://www.nlm.nih.gov/research/umls/rxnorm","code":"212232","display":"Calcium carbonate / vitamin D"}]},"subject":{"reference":"Patient/d1000000-0000-0000-0000-000000000004"},"dosageInstruction":[{"text":"500 mg / 400 UI una vez al dia","timing":{"repeat":{"frequency":1,"period":1,"periodUnit":"d"}},"doseQuantity":{"value":500,"unit":"mg","system":"http://unitsofmeasure.org","code":"mg"}}],"authoredOn":"2021-09-10"}'::jsonb,
 '22222222-2222-2222-2222-222222222222'),
('d1000000-0000-0000-0000-000000000004', 'bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb', 'active',
 '{"resourceType":"MedicationRequest","status":"active","intent":"order","medicationCodeableConcept":{"text":"Paracetamol","coding":[{"system":"http://www.nlm.nih.gov/research/umls/rxnorm","code":"161","display":"Acetaminophen"}]},"subject":{"reference":"Patient/d1000000-0000-0000-0000-000000000004"},"dosageInstruction":[{"text":"1 g segun necesidad por dolor articular, maximo 3 veces al dia","asNeededBoolean":true,"doseQuantity":{"value":1,"unit":"g","system":"http://unitsofmeasure.org","code":"g"}}],"authoredOn":"2024-05-01"}'::jsonb,
 '22222222-2222-2222-2222-222222222222');

insert into public.observations (patient_id, code, effective_date, resource, organization_id) values
('d1000000-0000-0000-0000-000000000004', 'tsh', '2026-06-10',
 '{"resourceType":"Observation","status":"final","code":{"coding":[{"system":"http://loinc.org","code":"3016-3","display":"TSH"}],"text":"Hormona estimulante de tiroides (TSH)"},"subject":{"reference":"Patient/d1000000-0000-0000-0000-000000000004"},"effectiveDateTime":"2026-06-10","valueQuantity":{"value":6.8,"unit":"mUI/L","system":"http://unitsofmeasure.org","code":"m[IU]/L"},"referenceRange":[{"low":{"value":0.4,"unit":"mUI/L"},"high":{"value":4.0,"unit":"mUI/L"},"text":"Normal: 0.4-4.0 mUI/L"}],"interpretation":[{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/v3-ObservationInterpretation","code":"H","display":"High"}]}]}'::jsonb,
 '11111111-1111-1111-1111-111111111111'),
('d1000000-0000-0000-0000-000000000004', 'dexa', '2026-05-20',
 '{"resourceType":"Observation","status":"final","code":{"coding":[{"system":"http://loinc.org","code":"38269-7","display":"Bone density T-score"}],"text":"Densitometria osea (T-score)"},"subject":{"reference":"Patient/d1000000-0000-0000-0000-000000000004"},"effectiveDateTime":"2026-05-20","valueQuantity":{"value":-2.7,"unit":"SD"},"referenceRange":[{"low":{"value":-1.0},"text":"Normal: T-score mayor a -1.0"}],"interpretation":[{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/v3-ObservationInterpretation","code":"L","display":"Low"}]}]}'::jsonb,
 '22222222-2222-2222-2222-222222222222');

insert into public.document_references (patient_id, doc_type, file_url, resource, organization_id) values
('d1000000-0000-0000-0000-000000000004', 'ecografia', 'https://placeholder.tekonex.demo/docs/eco-tiroidea-rgimenez.pdf',
 '{"resourceType":"DocumentReference","status":"current","type":{"coding":[{"system":"http://loinc.org","code":"45033-8","display":"Thyroid ultrasound"}],"text":"Ecografia tiroidea"},"subject":{"reference":"Patient/d1000000-0000-0000-0000-000000000004"},"date":"2026-06-12","content":[{"attachment":{"contentType":"application/pdf","url":"https://placeholder.tekonex.demo/docs/eco-tiroidea-rgimenez.pdf","title":"Ecografia tiroidea"}}]}'::jsonb,
 '11111111-1111-1111-1111-111111111111');

-- ============================================================
-- Paciente 5 (DEMO DE RESPALDO, no garantizado): Patricia Beatriz Nunez -- DNI 16789012
-- Fibrilacion auricular anticoagulada con Warfarina. Riesgo de
-- interaccion si se prescribe un AINE -- depende del criterio del
-- LLM, no hay regla deterministica (ver verificacion de codigo).
-- ============================================================
insert into public.patients (id, dni, resource) values (
  'd1000000-0000-0000-0000-000000000005', '16789012',
  '{"resourceType":"Patient","identifier":[{"system":"DNI","value":"16789012"}],"name":[{"text":"Patricia Beatriz Nunez"}],"birthDate":"1963-11-02","gender":"female","telecom":[{"system":"phone","value":"+5493794100005","use":"mobile"}]}'::jsonb
);

insert into public.conditions (patient_id, clinical_status, resource, organization_id) values
('d1000000-0000-0000-0000-000000000005', 'active',
 '{"resourceType":"Condition","clinicalStatus":{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/condition-clinical","code":"active","display":"Active"}]},"verificationStatus":{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/condition-ver-status","code":"confirmed"}]},"category":[{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/condition-category","code":"problem-list-item"}]}],"code":{"coding":[{"system":"http://hl7.org/fhir/sid/icd-10","code":"I48","display":"Atrial fibrillation"}],"text":"Fibrilacion auricular no valvular"},"subject":{"reference":"Patient/d1000000-0000-0000-0000-000000000005"},"onsetDateTime":"2022-04-18"}'::jsonb,
 '22222222-2222-2222-2222-222222222222');

insert into public.medication_requests (patient_id, practitioner_id, status, resource, organization_id) values
('d1000000-0000-0000-0000-000000000005', 'bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb', 'active',
 '{"resourceType":"MedicationRequest","status":"active","intent":"order","medicationCodeableConcept":{"text":"Warfarina","coding":[{"system":"http://www.nlm.nih.gov/research/umls/rxnorm","code":"11289","display":"Warfarin"}]},"subject":{"reference":"Patient/d1000000-0000-0000-0000-000000000005"},"dosageInstruction":[{"text":"5 mg dia por medio (dias alternos)","doseQuantity":{"value":5,"unit":"mg","system":"http://unitsofmeasure.org","code":"mg"}}],"authoredOn":"2022-04-20"}'::jsonb,
 '22222222-2222-2222-2222-222222222222');

insert into public.observations (patient_id, code, effective_date, resource, organization_id) values
('d1000000-0000-0000-0000-000000000005', 'inr', '2026-07-25',
 '{"resourceType":"Observation","status":"final","code":{"coding":[{"system":"http://loinc.org","code":"6301-6","display":"INR"}],"text":"Razon internacional normalizada (RIN/INR)"},"subject":{"reference":"Patient/d1000000-0000-0000-0000-000000000005"},"effectiveDateTime":"2026-07-25","valueQuantity":{"value":2.4,"unit":"ratio"},"referenceRange":[{"low":{"value":2.0},"high":{"value":3.0},"text":"Rango terapeutico: 2.0-3.0"}],"interpretation":[{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/v3-ObservationInterpretation","code":"N","display":"Normal"}]}]}'::jsonb,
 '22222222-2222-2222-2222-222222222222');

-- ============================================================
-- Paciente 6: Camila Ayelen Rojas -- DNI 40890123
-- Embarazo con diabetes gestacional (caso intermedio).
-- ============================================================
insert into public.patients (id, dni, resource) values (
  'd1000000-0000-0000-0000-000000000006', '40890123',
  '{"resourceType":"Patient","identifier":[{"system":"DNI","value":"40890123"}],"name":[{"text":"Camila Ayelen Rojas"}],"birthDate":"1999-08-19","gender":"female","telecom":[{"system":"phone","value":"+5493794100006","use":"mobile"}]}'::jsonb
);

insert into public.conditions (patient_id, clinical_status, resource, organization_id) values
('d1000000-0000-0000-0000-000000000006', 'active',
 '{"resourceType":"Condition","clinicalStatus":{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/condition-clinical","code":"active","display":"Active"}]},"verificationStatus":{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/condition-ver-status","code":"confirmed"}]},"category":[{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/condition-category","code":"problem-list-item"}]}],"code":{"coding":[{"system":"http://hl7.org/fhir/sid/icd-10","code":"Z33","display":"Pregnant state"}],"text":"Embarazo (24 semanas)"},"subject":{"reference":"Patient/d1000000-0000-0000-0000-000000000006"},"onsetDateTime":"2026-02-15"}'::jsonb,
 '11111111-1111-1111-1111-111111111111'),
('d1000000-0000-0000-0000-000000000006', 'active',
 '{"resourceType":"Condition","clinicalStatus":{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/condition-clinical","code":"active","display":"Active"}]},"verificationStatus":{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/condition-ver-status","code":"confirmed"}]},"category":[{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/condition-category","code":"problem-list-item"}]}],"code":{"coding":[{"system":"http://hl7.org/fhir/sid/icd-10","code":"O24.4","display":"Gestational diabetes"}],"text":"Diabetes gestacional (control con dieta)"},"subject":{"reference":"Patient/d1000000-0000-0000-0000-000000000006"},"onsetDateTime":"2026-06-01"}'::jsonb,
 '11111111-1111-1111-1111-111111111111');

insert into public.medication_requests (patient_id, practitioner_id, status, resource, organization_id) values
('d1000000-0000-0000-0000-000000000006', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', 'active',
 '{"resourceType":"MedicationRequest","status":"active","intent":"order","medicationCodeableConcept":{"text":"Acido folico","coding":[{"system":"http://www.nlm.nih.gov/research/umls/rxnorm","code":"4511","display":"Folic acid"}]},"subject":{"reference":"Patient/d1000000-0000-0000-0000-000000000006"},"dosageInstruction":[{"text":"1 mg una vez al dia","timing":{"repeat":{"frequency":1,"period":1,"periodUnit":"d"}},"doseQuantity":{"value":1,"unit":"mg","system":"http://unitsofmeasure.org","code":"mg"}}],"authoredOn":"2026-02-20"}'::jsonb,
 '11111111-1111-1111-1111-111111111111');

insert into public.observations (patient_id, code, effective_date, resource, organization_id) values
('d1000000-0000-0000-0000-000000000006', 'glucosa-ayunas', '2026-07-10',
 '{"resourceType":"Observation","status":"final","code":{"coding":[{"system":"http://loinc.org","code":"1558-6","display":"Fasting glucose"}],"text":"Glucosa en ayunas"},"subject":{"reference":"Patient/d1000000-0000-0000-0000-000000000006"},"effectiveDateTime":"2026-07-10","valueQuantity":{"value":105,"unit":"mg/dL","system":"http://unitsofmeasure.org","code":"mg/dL"},"referenceRange":[{"high":{"value":92,"unit":"mg/dL"},"text":"Normal gestacional: <92 mg/dL"}],"interpretation":[{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/v3-ObservationInterpretation","code":"H","display":"High"}]}]}'::jsonb,
 '11111111-1111-1111-1111-111111111111');

insert into public.document_references (patient_id, doc_type, file_url, resource, organization_id) values
('d1000000-0000-0000-0000-000000000006', 'ecografia', 'https://placeholder.tekonex.demo/docs/eco-obstetrica-crojas.pdf',
 '{"resourceType":"DocumentReference","status":"current","type":{"coding":[{"system":"http://loinc.org","code":"11631-9","display":"Obstetric ultrasound"}],"text":"Ecografia obstetrica"},"subject":{"reference":"Patient/d1000000-0000-0000-0000-000000000006"},"date":"2026-07-05","content":[{"attachment":{"contentType":"application/pdf","url":"https://placeholder.tekonex.demo/docs/eco-obstetrica-crojas.pdf","title":"Ecografia obstetrica"}}]}'::jsonb,
 '11111111-1111-1111-1111-111111111111');

-- ============================================================
-- Paciente 7: Diego Martin Acosta -- DNI 34901234
-- Condicion aguda reciente, simple (contraste rapido).
-- ============================================================
insert into public.patients (id, dni, resource) values (
  'd1000000-0000-0000-0000-000000000007', '34901234',
  '{"resourceType":"Patient","identifier":[{"system":"DNI","value":"34901234"}],"name":[{"text":"Diego Martin Acosta"}],"birthDate":"1992-10-05","gender":"male","telecom":[{"system":"phone","value":"+5493794100007","use":"mobile"}]}'::jsonb
);

insert into public.conditions (patient_id, clinical_status, resource, organization_id) values
('d1000000-0000-0000-0000-000000000007', 'active',
 '{"resourceType":"Condition","clinicalStatus":{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/condition-clinical","code":"active","display":"Active"}]},"verificationStatus":{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/condition-ver-status","code":"confirmed"}]},"category":[{"coding":[{"system":"http://terminology.hl7.org/CodeSystem/condition-category","code":"encounter-diagnosis"}]}],"code":{"coding":[{"system":"http://hl7.org/fhir/sid/icd-10","code":"S82.6","display":"Fracture of lateral malleolus"}],"text":"Fractura de tobillo derecho"},"subject":{"reference":"Patient/d1000000-0000-0000-0000-000000000007"},"onsetDateTime":"2026-07-29"}'::jsonb,
 '22222222-2222-2222-2222-222222222222');

insert into public.medication_requests (patient_id, practitioner_id, status, resource, organization_id) values
('d1000000-0000-0000-0000-000000000007', 'bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb', 'active',
 '{"resourceType":"MedicationRequest","status":"active","intent":"order","medicationCodeableConcept":{"text":"Paracetamol","coding":[{"system":"http://www.nlm.nih.gov/research/umls/rxnorm","code":"161","display":"Acetaminophen"}]},"subject":{"reference":"Patient/d1000000-0000-0000-0000-000000000007"},"dosageInstruction":[{"text":"1 g cada 8 horas","timing":{"repeat":{"frequency":3,"period":1,"periodUnit":"d"}},"doseQuantity":{"value":1,"unit":"g","system":"http://unitsofmeasure.org","code":"g"}}],"authoredOn":"2026-07-29"}'::jsonb,
 '22222222-2222-2222-2222-222222222222');

insert into public.document_references (patient_id, doc_type, file_url, resource, organization_id) values
('d1000000-0000-0000-0000-000000000007', 'radiografia', 'https://placeholder.tekonex.demo/docs/rx-tobillo-dacosta.pdf',
 '{"resourceType":"DocumentReference","status":"current","type":{"coding":[{"system":"http://loinc.org","code":"36643-5","display":"X-ray study"}],"text":"Radiografia de tobillo"},"subject":{"reference":"Patient/d1000000-0000-0000-0000-000000000007"},"date":"2026-07-29","content":[{"attachment":{"contentType":"application/pdf","url":"https://placeholder.tekonex.demo/docs/rx-tobillo-dacosta.pdf","title":"Radiografia de tobillo"}}]}'::jsonb,
 '22222222-2222-2222-2222-222222222222');
