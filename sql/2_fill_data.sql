-- =====================================================
-- Step 2: complete data for database_task
-- Run as root AFTER 1_schema_extensions.sql.
-- Empties all tables first, so it can be run as often as needed.
-- Users and roles are not affected.
-- =====================================================

use database_task;
set names utf8mb4;

-- ---------- empty all tables ----------
set foreign_key_checks = 0;
truncate table sample;
truncate table product;
truncate table analyst_qualification;
truncate table test;
truncate table analyst;
truncate table client;
truncate table cost_center;
truncate table employee;
truncate table salary;
truncate table site_department;
truncate table department;
truncate table site;
set foreign_key_checks = 1;

-- ---------- site ----------
insert into site (site_id, site_name, city, country) values
(1, 'Basel Headquarters',  'Basel',       'Switzerland'),
(2, 'Muttenz Plant',       'Muttenz',     'Switzerland'),
(3, 'Grenzach Plant',      'Grenzach',    'Germany'),
(4, 'Kaiseraugst Plant',   'Kaiseraugst', 'Switzerland'),
(5, 'Schweizerhalle Site', 'Pratteln',    'Switzerland');

-- ---------- department (heads are set after the employees exist) ----------
insert into department (department_id, work_field, department_head) values
(1, 'Production',               null),
(2, 'Quality Control',          null),
(3, 'Research and Development', null),
(4, 'Logistics',                null),
(5, 'Regulatory Affairs',       null);

-- ---------- site_department ----------
insert into site_department (site_department_id, site_id, department_id) values
(1,  1, 3),   -- R&D Basel
(2,  1, 2),   -- Quality Control Basel
(3,  2, 1),   -- Production Muttenz
(4,  2, 2),   -- Quality Control Muttenz
(5,  3, 1),   -- Production Grenzach
(6,  4, 1),   -- Production Kaiseraugst
(7,  4, 4),   -- Logistics Kaiseraugst
(8,  5, 1),   -- Production Schweizerhalle
(9,  1, 5),   -- Regulatory Affairs Basel
(10, 5, 2);   -- Quality Control Schweizerhalle

-- ---------- salary ----------
insert into salary (salary_level, min_salary, max_salary) values
(1,  4000,  5000),
(2,  5000,  6500),
(3,  6500,  8500),
(4,  8500, 12000),
(5, 12000, 16000);

-- ---------- employee ----------
insert into employee (employee_id, name, surname, job_title, salary_level, salary, work_location) values
(1,  'Anna',   'Meier',      'Head of Quality Control',    4, 10500,  2),
(2,  'Lukas',  'Huber',      'Lab Analyst',                2,  5800,  2),
(3,  'Sara',   'Keller',     'Lab Analyst',                2,  6100,  4),
(4,  'Marco',  'Rossi',      'R&D Scientist',              3,  7200,  1),
(5,  'Julia',  'Brunner',    'Production Manager',         4,  9800,  5),
(6,  'Thomas', 'Müller',     'Production Operator',        1,  4650,  5),
(7,  'Laura',  'Schmid',     'Lab Technician',             2,  5350,  4),
(8,  'Daniel', 'Weber',      'Production Operator',        1,  4400,  3),
(9,  'Nina',   'Frei',       'Senior Lab Analyst',         3,  7900,  2),
(10, 'Stefan', 'Graf',       'Site Manager Grenzach',      4, 11200,  5),
(11, 'Lea',    'Baumann',    'Lab Analyst',                2,  6000, 10),
(12, 'Jan',    'Steiner',    'Production Operator',        1,  4800,  8),
(13, 'Peter',  'Wyss',       'Head of Regulatory Affairs', 5, 13500,  9),
(14, 'Elena',  'Bianchi',    'Logistics Coordinator',      2,  5600,  7),
(15, 'David',  'Zimmermann', 'Production Supervisor',      3,  7600,  6),
(16, 'Simon',  'Fischer',    'Immunology Analyst',         2,  6200, 10),
(17, 'Chiara', 'Moretti',    'Senior Immunology Analyst',  3,  7800, 10),
(18, 'Marie',  'Dubois',     'Production Scientist Biologics', 3, 7000, 8);

-- ---------- department heads ----------
update department set department_head = 5  where department_id = 1;
update department set department_head = 1  where department_id = 2;
update department set department_head = 4  where department_id = 3;
update department set department_head = 14 where department_id = 4;
update department set department_head = 13 where department_id = 5;

-- ---------- cost_center ----------
insert into cost_center (cost_center_id, code, name, site_department_id, cost_center_head) values
(1, 'CC-4100', 'Production Muttenz',        3,  5),
(2, 'CC-4200', 'Production Grenzach',       5,  5),
(3, 'CC-5100', 'R&D Basel',                 1,  4),
(4, 'CC-6100', 'Quality Control Muttenz',   4,  1),
(5, 'CC-4300', 'Production Kaiseraugst',    6, 15),
(6, 'CC-4400', 'Production Schweizerhalle', 8,  5),
(7, 'CC-6200', 'Quality Control Basel',     2,  1),
(8, 'CC-7100', 'Logistics Kaiseraugst',     7, 14),
(9, 'CC-8100', 'Regulatory Affairs Basel',  9, 13);

-- ---------- client ----------
insert into client (client_id, cost_center_id, active) values
(2,  7, true),   -- Lukas Huber (also analyst)
(3,  4, true),   -- Sara Keller (also analyst)
(4,  3, true),   -- Marco Rossi
(5,  2, true),   -- Julia Brunner
(6,  2, true),   -- Thomas Müller
(8,  1, true),   -- Daniel Weber
(12, 6, true),   -- Jan Steiner
(13, 9, true),   -- Peter Wyss
(15, 5, true),   -- David Zimmermann
(18, 6, true);   -- Marie Dubois

-- ---------- analyst ----------
insert into analyst (analyst_id, analyst_since, active) values
(1,  '2015-03-01', true),   -- Anna Meier
(2,  '2020-08-15', true),   -- Lukas Huber (also client)
(3,  '2022-01-10', true),   -- Sara Keller (also client)
(7,  '2023-02-01', true),   -- Laura Schmid
(9,  '2018-05-02', true),   -- Nina Frei
(11, '2024-09-01', true),   -- Lea Baumann
(16, '2021-04-01', true),   -- Simon Fischer (immunology)
(17, '2019-09-01', true);   -- Chiara Moretti (immunology)

-- ---------- test (info_url: MeSH entry of the method or the ICH guideline) ----------
insert into test (test_id, name_long, duration_days, lloq, lloq_unit, info_url) values
(1, 'HPLC Purity Assay',             3, 0.05,  '%',     'https://meshb.nlm.nih.gov/record/ui?ui=D002851'),
(2, 'Residual Solvents by GC',       5, 10,    'ppm',   'https://database.ich.org/sites/default/files/ICH_Q3C-R8_Guideline_Step4_2021_0422.pdf'),
(3, 'Heavy Metals by ICP-MS',        7, 0.5,   'mg/kg', 'https://database.ich.org/sites/default/files/Q3D-R2_Guideline_Step4_2022_0308.pdf'),
(4, 'Total Aerobic Microbial Count', 5, 10,    'CFU/g', 'https://meshb.nlm.nih.gov/record/ui?ui=D015169'),
(5, 'Water Content (Karl Fischer)',  2, 0.1,   '%',     'https://meshb.nlm.nih.gov/record/ui?ui=D017186'),
(6, 'pH Value',                      1, null,  null,    'https://meshb.nlm.nih.gov/record/ui?ui=D006863'),
(7, 'Particle Size Distribution',    4, 1,     'µm',    'https://meshb.nlm.nih.gov/record/ui?ui=D010316'),
(8, 'Endotoxin Test (LAL)',          3, 0.005, 'EU/mL', 'https://meshb.nlm.nih.gov/record/ui?ui=D008033'),
(9, 'ELISA IgA',                     2, 0.5,   'µg/mL', 'https://meshb.nlm.nih.gov/record/ui?ui=D007070'),
(10, 'ELISA IgM',                    2, 0.5,   'µg/mL', 'https://meshb.nlm.nih.gov/record/ui?ui=D007075');

-- ---------- analyst_qualification ----------
insert into analyst_qualification (analyst_id, test_id, qualified_since, valid_until) values
(1,  1, '2015-06-01', null),           -- Anna: HPLC Purity
(1,  3, '2016-02-01', '2027-02-01'),   -- Anna: Heavy Metals
(1,  8, '2017-09-15', null),           -- Anna: Endotoxin
(2,  1, '2020-10-01', '2026-12-31'),   -- Lukas: HPLC Purity
(2,  2, '2021-03-15', null),           -- Lukas: Residual Solvents
(3,  4, '2022-04-01', null),           -- Sara: Microbial Count
(3,  5, '2022-06-15', null),           -- Sara: Karl Fischer
(3,  8, '2023-01-20', null),           -- Sara: Endotoxin
(7,  5, '2023-03-01', '2024-03-01'),   -- Laura: Karl Fischer (expired)
(7,  6, '2023-03-01', null),           -- Laura: pH
(9,  2, '2018-09-01', null),           -- Nina: Residual Solvents
(9,  7, '2019-04-10', null),           -- Nina: Particle Size
(11, 1, '2024-10-15', null),           -- Lea: HPLC Purity
(11, 6, '2025-01-10', null),           -- Lea: pH
(16, 9,  '2021-06-01', null),          -- Simon: ELISA IgA
(16, 10, '2021-06-01', null),          -- Simon: ELISA IgM
(17, 9,  '2019-11-01', null),          -- Chiara: ELISA IgA
(17, 10, '2019-11-01', null);          -- Chiara: ELISA IgM

-- ---------- product ----------
-- pubchem_cid -> https://pubchem.ncbi.nlm.nih.gov/compound/<cid>   (small molecules)
-- pubchem_sid -> https://pubchem.ncbi.nlm.nih.gov/substance/<sid>  (proteins, no compound page)
insert into product (product_id, name, pubchem_cid, pubchem_sid) values
(1, 'Paracetamol', 1983, null),    -- made in Muttenz
(2, 'Ibuprofen', 3672, null),    -- made in Muttenz
(3, 'Aspirin', 2244, null),    -- made in Grenzach
(4, 'Diclofenac', 3033, null),    -- made in Grenzach
(5, 'Metformin', 4091, null),    -- made in Kaiseraugst
(6, 'Omeprazole', 4594, null),    -- made in Kaiseraugst
(7, 'Caffeine', 2519, null),    -- made in Schweizerhalle
(8, 'Amoxicillin', 33613, null),   -- made in Schweizerhalle
(9, 'Human Normal Immunoglobulin IV (IVIG)', null, 490427),     -- made in Schweizerhalle
(10, 'Human Normal Immunoglobulin (Gammaglobulin)', null, 135305433);   -- made in Schweizerhalle

-- ---------- sample (sample_id and due_date are set by MySQL) ----------
insert into sample (batch_no, product_id, client_id, test_id, analyst_id, creation_date, analysed, current_location, analysis_location, result_value, result_date) values
('GR-26001', 3, 6, 5, 3, '2026-01-10', true, 4, 4, 1.84, '2026-01-13'),
('SH-26001', 7, 12, 1, 1, '2026-01-12', true, 2, 2, 99.25, '2026-01-21'),
('KA-26001', 6, 15, 3, 1, '2026-01-29', true, 2, 2, 7.32, '2026-02-05'),
('KA-26001', 6, 15, 4, 3, '2026-01-29', true, 4, 4, 560, '2026-02-03'),
('KA-26001', 6, 15, 8, 1, '2026-01-29', true, 2, 2, 0.05, '2026-02-02'),
('GR-26002', 3, 5, 3, 1, '2026-02-01', false, 2, 2, null, null),
('GR-26003', 3, 6, 6, 7, '2026-02-02', true, 4, 4, 5.98, '2026-02-09'),
('SH-26002', 8, 12, 5, 3, '2026-02-03', true, 4, 4, 2.86, '2026-02-28'),
('SH-26002', 8, 12, 1, 1, '2026-02-03', true, 2, 2, 99.32, '2026-02-27'),
('SH-26003', 8, 12, 3, 1, '2026-02-06', true, 2, 2, 0.85, '2026-02-14'),
('SH-26003', 8, 12, 8, 3, '2026-02-06', true, 4, 4, 0.212, '2026-02-25'),
('MU-26001', 1, 8, 8, 3, '2026-02-09', true, 4, 4, 0.158, '2026-02-16'),
('MU-26001', 1, 8, 3, 1, '2026-02-09', true, 2, 2, 1.27, '2026-02-17'),
('MU-26001', 1, 8, 7, 9, '2026-02-09', true, 2, 2, 68.4, '2026-02-14'),
('GR-26004', 4, 6, 4, 3, '2026-02-11', true, 4, 4, 730, '2026-02-16'),
('GR-26004', 4, 6, 8, 3, '2026-02-11', true, 4, 4, 0.251, '2026-02-15'),
('SH-26004', 7, 12, 4, 3, '2026-02-14', true, 4, 4, 410, '2026-02-25'),
('SH-26005', 7, 12, 4, 3, '2026-02-23', true, 4, 4, 470, '2026-03-03'),
('SH-26005', 7, 12, 6, 11, '2026-02-23', true, 10, 10, 4.63, '2026-03-02'),
('SH-26005', 7, 12, 3, 1, '2026-02-23', true, 2, 2, 4.81, '2026-03-02'),
('RD-26001', 2, 4, 3, 1, '2026-02-27', true, 2, 2, 5.97, '2026-03-08'),
('RD-26001', 2, 4, 6, 7, '2026-02-27', true, 4, 4, 4.41, '2026-02-28'),
('GR-26005', 3, 5, 1, 11, '2026-03-03', true, 10, 10, 98.98, '2026-03-12'),
('GR-26005', 3, 5, 3, 1, '2026-03-03', true, 2, 2, 0.79, '2026-03-24'),
('GR-26006', 3, 13, 3, 1, '2026-03-03', true, 2, 2, 4.69, '2026-03-16'),
('GR-26006', 3, 13, 5, 3, '2026-03-03', true, 4, 4, 1.48, '2026-03-11'),
('GR-26007', 3, 5, 2, 2, '2026-03-03', true, 2, 2, 231, '2026-03-12'),
('REF-26001', 6, 3, 2, 9, '2026-03-21', true, 2, 2, 380, '2026-03-26'),
('GR-26008', 4, 6, 8, 3, '2026-03-24', true, 4, 4, 0.35, '2026-04-15'),
('SH-26006', 8, 12, 4, 3, '2026-03-24', true, 4, 4, 400, '2026-04-03'),
('SH-26006', 8, 12, 7, 9, '2026-03-24', true, 2, 2, 126.9, '2026-04-02'),
('KA-26002', 5, 13, 6, 7, '2026-03-25', true, 4, 4, 7.1, '2026-03-29'),
('KA-26002', 5, 13, 2, 9, '2026-03-25', true, 2, 2, 170, '2026-04-02'),
('REF-26002', 4, 3, 3, 1, '2026-04-04', false, 2, 2, null, null),
('GR-26009', 3, 5, 4, 3, '2026-04-17', true, 4, 4, 80, '2026-04-25'),
('GR-26010', 3, 6, 5, 3, '2026-04-17', true, 4, 4, 0.67, '2026-04-21'),
('GR-26011', 4, 5, 2, 2, '2026-04-30', true, 2, 2, 414, '2026-05-08'),
('RD-26002', 6, 4, 2, 2, '2026-05-05', true, 2, 2, 210, '2026-05-11'),
('RD-26002', 6, 4, 7, 9, '2026-05-05', true, 2, 2, 126.5, '2026-05-10'),
('KA-26003', 5, 15, 7, 9, '2026-05-07', true, 2, 2, 111.8, '2026-05-26'),
('MU-26002', 1, 8, 1, 2, '2026-05-08', true, 2, 2, 99.74, '2026-06-02'),
('MU-26002', 1, 8, 6, 7, '2026-05-08', true, 4, 4, 4.29, '2026-05-25'),
('GR-26012', 3, 6, 5, 3, '2026-05-20', true, 4, 4, 1.13, '2026-05-27'),
('GR-26012', 3, 6, 3, 1, '2026-05-20', true, 2, 2, 1.87, '2026-05-31'),
('GR-26012', 3, 6, 6, 11, '2026-05-20', true, 10, 10, 5.47, '2026-05-22'),
('GR-26013', 3, 6, 4, 3, '2026-05-24', true, 4, 4, 410, '2026-06-02'),
('GR-26013', 3, 6, 8, 3, '2026-05-24', true, 4, 4, 0.475, '2026-06-16'),
('SH-26007', 8, 12, 6, 11, '2026-05-25', true, 10, 10, 4.19, '2026-05-31'),
('SH-26007', 8, 12, 7, 9, '2026-05-25', true, 2, 2, 123.7, '2026-06-19'),
('SH-26007', 8, 12, 2, 9, '2026-05-25', true, 2, 2, 186, '2026-06-02'),
('GR-26014', 3, 6, 3, 1, '2026-05-28', true, 2, 2, 0.97, '2026-06-07'),
('GR-26014', 3, 6, 4, 3, '2026-05-28', true, 4, 4, 570, '2026-06-03'),
('KA-26004', 5, 15, 2, 2, '2026-06-02', true, 2, 2, 276, '2026-06-09'),
('GR-26015', 4, 13, 8, 1, '2026-06-05', true, 2, 2, 0.08, '2026-06-12'),
('GR-26015', 4, 13, 1, 2, '2026-06-05', true, 2, 2, 99.36, '2026-06-10'),
('GR-26015', 4, 13, 5, 3, '2026-06-05', true, 4, 4, 2.8, '2026-06-08'),
('RD-26003', 3, 4, 1, 11, '2026-06-10', true, 10, 10, 99.84, '2026-06-15'),
('RD-26003', 3, 4, 5, 3, '2026-06-10', true, 4, 4, 0.64, '2026-06-15'),
('RD-26003', 3, 4, 7, 9, '2026-06-10', true, 2, 2, 82.5, '2026-06-17'),
('SH-26008', 7, 12, 6, 7, '2026-06-14', true, 4, 4, 4.36, '2026-06-16'),
('SH-26009', 7, 12, 5, 3, '2026-06-16', true, 4, 4, 2.21, '2026-06-20'),
('SH-26009', 7, 12, 7, 9, '2026-06-16', true, 2, 2, 23.0, '2026-06-24'),
('SH-26009', 7, 12, 1, 2, '2026-06-16', true, 2, 2, 99.01, '2026-07-09'),
('SH-26010', 8, 12, 1, 2, '2026-06-19', true, 2, 2, 99.56, '2026-06-22'),
('SH-26010', 8, 12, 4, 3, '2026-06-19', true, 4, 4, 120, '2026-06-29'),
('SH-26010', 8, 12, 5, 3, '2026-06-19', true, 4, 4, 2.38, '2026-06-23'),
('GR-26016', 3, 5, 3, 1, '2026-06-20', true, 2, 2, 6.29, '2026-07-10'),
('SH-26011', 8, 12, 2, 9, '2026-06-27', true, 2, 2, 234, '2026-07-08'),
('GR-26017', 3, 5, 5, 3, '2026-07-05', true, 4, 4, 3.67, '2026-07-11'),
('GR-26017', 3, 5, 2, 9, '2026-07-05', true, 2, 2, 366, '2026-07-23'),
('MU-26003', 2, 8, 7, 9, '2026-07-12', true, 2, 2, 124.4, '2026-07-21'),
('MU-26003', 2, 8, 3, 1, '2026-07-12', true, 2, 2, 3.17, '2026-07-22'),
('KA-26005', 5, 15, 6, 7, '2026-07-13', true, 4, 4, 6.77, '2026-07-14'),
('KA-26005', 5, 15, 3, 1, '2026-07-13', true, 2, 2, 5.69, '2026-07-21'),
('KA-26006', 6, 13, 8, 3, '2026-07-29', true, 4, 4, 0.405, '2026-08-20'),
('KA-26006', 6, 13, 6, 11, '2026-07-29', false, 10, 10, null, null),
('KA-26006', 6, 13, 1, 2, '2026-07-29', true, 2, 2, 99.84, '2026-08-03'),
('GR-26018', 4, 5, 3, 1, '2026-08-04', false, 2, 2, null, null),
('GR-26019', 4, 6, 5, 3, '2026-08-09', true, 4, 4, 0.55, '2026-08-12'),
('GR-26019', 4, 6, 3, 1, '2026-08-09', true, 2, 2, 2.03, '2026-08-18'),
('GR-26019', 4, 6, 1, 2, '2026-08-09', true, 2, 2, 99.68, '2026-08-16'),
('KA-26007', 5, 15, 4, 3, '2026-08-10', true, 4, 4, 450, '2026-08-20'),
('KA-26007', 5, 15, 8, 3, '2026-08-10', true, 4, 4, 0.418, '2026-08-13'),
('MU-26004', 1, 13, 1, 2, '2026-08-10', true, 2, 2, 99.6, '2026-08-16'),
('MU-26004', 1, 13, 6, 11, '2026-08-10', true, 10, 10, 7.11, '2026-08-14'),
('MU-26004', 1, 13, 8, 1, '2026-08-10', true, 2, 2, 0.17, '2026-08-18'),
('SH-26012', 7, 12, 6, 11, '2026-08-10', false, 10, 10, null, null),
('SH-26013', 8, 12, 6, 7, '2026-08-11', true, 4, 4, 5.39, '2026-08-17'),
('SH-26013', 8, 12, 1, 2, '2026-08-11', true, 2, 2, 99.51, '2026-08-14'),
('KA-26008', 5, 15, 6, 7, '2026-08-14', true, 4, 4, 4.1, '2026-08-16'),
('GR-26020', 3, 6, 6, 11, '2026-08-26', true, 10, 10, 6.82, '2026-08-30'),
('GR-26021', 3, 6, 3, 1, '2026-08-27', true, 2, 2, 4.97, '2026-09-09'),
('GR-26022', 4, 5, 1, 11, '2026-08-28', true, 10, 10, 98.72, '2026-09-02'),
('MU-26005', 1, 8, 2, 2, '2026-09-01', true, 2, 2, 21, '2026-09-06'),
('MU-26005', 1, 8, 7, 9, '2026-09-01', true, 2, 2, 33.4, '2026-09-26'),
('MU-26005', 1, 8, 4, 3, '2026-09-01', true, 4, 4, 560, '2026-09-07'),
('SH-26014', 7, 12, 2, 9, '2026-09-13', true, 2, 2, 374, '2026-10-01'),
('RD-26004', 5, 4, 8, 3, '2026-09-22', true, 4, 4, 0.11, '2026-09-27'),
('RD-26004', 5, 4, 4, 3, '2026-09-22', true, 4, 4, 760, '2026-10-03'),
('SH-26015', 7, 12, 3, 1, '2026-09-29', true, 2, 2, 3.64, '2026-10-10'),
('KA-26009', 6, 15, 4, 3, '2026-10-03', true, 4, 4, 460, '2026-10-13'),
('KA-26009', 6, 15, 5, 3, '2026-10-03', true, 4, 4, 2.67, '2026-10-28'),
('KA-26010', 5, 15, 8, 1, '2026-10-12', true, 2, 2, 0.414, '2026-11-02'),
('KA-26010', 5, 15, 5, 3, '2026-10-12', true, 4, 4, 2.44, '2026-10-29'),
('GR-26023', 4, 6, 4, 3, '2026-10-14', true, 4, 4, 570, '2026-10-19'),
('GR-26023', 4, 6, 1, 2, '2026-10-14', true, 2, 2, 98.51, '2026-10-21'),
('SH-26016', 7, 12, 2, 9, '2026-10-21', true, 2, 2, 77, '2026-10-27'),
('SH-26016', 7, 12, 7, 9, '2026-10-21', true, 2, 2, 92.3, '2026-10-25'),
('SH-26016', 7, 12, 1, 1, '2026-10-21', true, 2, 2, 99.24, '2026-10-28'),
('GR-26024', 4, 5, 2, 9, '2026-10-22', true, 2, 2, 61, '2026-11-02'),
('GR-26024', 4, 5, 1, 1, '2026-10-22', true, 2, 2, 98.77, '2026-10-26'),
('GR-26024', 4, 5, 4, 3, '2026-10-22', true, 4, 4, 650, '2026-10-27'),
('KA-26011', 5, 15, 5, 3, '2026-11-04', true, 4, 4, 3.44, '2026-11-06'),
('GR-26025', 4, 5, 3, 1, '2026-11-09', true, 2, 2, 2.94, '2026-11-30'),
('GR-26025', 4, 5, 2, null, '2026-11-09', false, 2, 2, null, null),
('GR-26025', 4, 5, 8, 3, '2026-11-09', false, 4, 4, null, null),
('GR-26026', 3, 6, 5, 3, '2026-11-11', false, 4, 4, null, null),
('GR-26026', 3, 6, 3, 1, '2026-11-11', false, 2, 2, null, null),
('GR-26027', 4, 6, 5, 3, '2026-11-12', true, 4, 4, 2.35, '2026-11-30'),
('GR-26028', 3, 6, 7, 9, '2026-11-13', true, 2, 2, 86.1, '2026-11-20'),
('SH-26017', 8, 12, 8, 1, '2026-11-13', false, 2, 2, null, null),
('SH-26017', 8, 12, 5, null, '2026-11-13', false, 4, 4, null, null),
('GR-26029', 4, 6, 6, 11, '2026-11-14', true, 10, 10, 7.3, '2026-11-19'),
('GR-26029', 4, 6, 5, null, '2026-11-14', false, 4, 4, null, null),
('GR-26029', 4, 6, 7, 9, '2026-11-14', true, 2, 2, 140.0, '2026-11-20'),
('GR-26030', 4, 6, 5, 3, '2026-11-15', true, 4, 4, 3.8, '2026-11-30'),
('GR-26030', 4, 6, 8, 1, '2026-11-15', true, 2, 2, 0.199, '2026-11-18'),
('SH-26018', 7, 12, 7, 9, '2026-11-15', true, 2, 2, 51.3, '2026-11-24'),
('SH-26018', 7, 12, 4, 3, '2026-11-15', true, 4, 4, 390, '2026-11-25'),
('SH-26018', 7, 12, 5, null, '2026-11-15', false, 4, 4, null, null),
('GR-26031', 4, 6, 3, null, '2026-11-16', false, 2, 2, null, null),
('KA-26012', 6, 15, 4, 3, '2026-11-16', true, 4, 4, 200, '2026-11-27'),
('MU-26006', 2, 8, 7, 9, '2026-11-16', true, 2, 2, 105.8, '2026-11-30'),
('MU-26006', 2, 8, 6, null, '2026-11-16', false, 10, 10, null, null),
('MU-26006', 2, 8, 8, 3, '2026-11-16', false, 4, 4, null, null),
('REF-26003', 6, 2, 7, null, '2026-11-18', false, 2, 2, null, null),
('MU-26007', 2, 8, 8, 3, '2026-11-19', true, 4, 4, 0.484, '2026-11-23'),
('GR-26032', 4, 6, 7, 9, '2026-11-22', true, 2, 2, 71.8, '2026-11-26'),
('GR-26033', 3, 5, 2, 9, '2026-11-23', false, 2, 2, null, null),
('GR-26033', 3, 5, 3, null, '2026-11-23', false, 5, 2, null, null),
('GR-26034', 3, 5, 1, 1, '2026-11-26', false, 2, 2, null, null),
('GR-26034', 3, 5, 4, 3, '2026-11-26', false, 4, 4, null, null),
('GR-26035', 4, 5, 4, null, '2026-11-27', false, 5, 4, null, null),
('GR-26036', 4, 6, 7, 9, '2026-11-27', false, 2, 2, null, null),
('GR-26036', 4, 6, 8, null, '2026-11-27', false, 2, 2, null, null),
('SH-26019', 8, 12, 7, null, '2026-11-27', false, 2, 2, null, null),
('SH-26019', 8, 12, 1, null, '2026-11-27', false, 10, 10, null, null),
('MU-26008', 1, 8, 4, null, '2026-11-28', false, 4, 4, null, null),
('KA-26013', 5, 15, 7, null, '2026-11-29', false, 7, 2, null, null),
('KA-26013', 5, 15, 8, null, '2026-11-29', false, 2, 2, null, null);

-- ---------- ELISA samples of the immunoglobulin products (QC Schweizerhalle) ----------
insert into sample (batch_no, product_id, client_id, test_id, analyst_id, creation_date, analysed, current_location, analysis_location, result_value, result_date) values
('IG-26001', 10, 12, 9, 16, '2026-03-11', true, 10, 10, 33.4, '2026-03-18'),
('IG-26001', 10, 12, 10, 16, '2026-03-11', true, 10, 10, 24.9, '2026-03-16'),
('IG-26002', 9, 18, 9, 16, '2026-03-22', true, 10, 10, 8.2, '2026-03-27'),
('IG-26002', 9, 18, 10, 16, '2026-03-22', true, 10, 10, 9.5, '2026-03-29'),
('IG-26002', 9, 18, 6, 11, '2026-03-22', false, 10, 10, null, null),
('IG-26003', 9, 18, 9, 16, '2026-04-04', true, 10, 10, 17.9, '2026-04-09'),
('IG-26003', 9, 18, 10, 17, '2026-04-04', true, 10, 10, 13.2, '2026-04-08'),
('IG-26004', 9, 18, 9, 17, '2026-04-07', true, 10, 10, 5.0, '2026-04-09'),
('IG-26004', 9, 18, 10, 17, '2026-04-07', true, 10, 10, 24.3, '2026-04-25'),
('IG-26005', 10, 12, 9, 17, '2026-04-08', true, 10, 10, 11.2, '2026-04-12'),
('IG-26005', 10, 12, 10, 17, '2026-04-08', true, 10, 10, 7.1, '2026-04-25'),
('IG-26005', 10, 12, 6, 11, '2026-04-08', true, 10, 10, 6.97, '2026-04-12'),
('IG-26006', 10, 12, 9, 16, '2026-07-26', true, 10, 10, 16.5, '2026-07-30'),
('IG-26006', 10, 12, 10, 17, '2026-07-26', true, 10, 10, 14.5, '2026-08-01'),
('IG-26007', 9, 13, 9, 16, '2026-08-12', true, 10, 10, 11.5, '2026-08-14'),
('IG-26007', 9, 13, 10, 17, '2026-08-12', true, 10, 10, 10.9, '2026-08-15'),
('IG-26008', 9, 18, 9, 17, '2026-08-14', true, 10, 10, 25.6, '2026-08-16'),
('IG-26008', 9, 18, 10, 16, '2026-08-14', true, 10, 10, 15.4, '2026-08-16'),
('IG-26008', 9, 18, 6, 11, '2026-08-14', true, 10, 10, 7.02, '2026-08-17'),
('IG-26009', 10, 12, 9, 16, '2026-09-10', true, 10, 10, 39.8, '2026-09-14'),
('IG-26009', 10, 12, 10, 16, '2026-09-10', true, 10, 10, 15.7, '2026-09-14'),
('IG-26010', 10, 18, 9, 17, '2026-10-04', true, 10, 10, 9.9, '2026-10-11'),
('IG-26010', 10, 18, 10, 17, '2026-10-04', true, 10, 10, 6.9, '2026-10-07'),
('IG-26011', 10, 18, 9, 17, '2026-10-20', true, 10, 10, 25.3, '2026-10-24'),
('IG-26011', 10, 18, 10, 17, '2026-10-20', true, 10, 10, 7.6, '2026-10-23'),
('IG-26012', 10, 18, 9, 17, '2026-10-25', true, 10, 10, 11.2, '2026-10-28'),
('IG-26012', 10, 18, 10, 16, '2026-10-25', true, 10, 10, 1.4, '2026-10-29'),
('IG-26012', 10, 18, 6, 11, '2026-10-25', true, 10, 10, 5.93, '2026-10-30'),
('IG-26013', 9, 18, 9, 17, '2026-11-18', false, 10, 10, null, null),
('IG-26013', 9, 18, 10, 17, '2026-11-18', true, 10, 10, 6.5, '2026-11-23');
