-- ============================================================
-- Seed data for cliniqueDigital
-- All users share the password: password123
-- (BCrypt hash generated with the app's jbcrypt library)
-- Enum storage: role/blood = STRING ; availability.status,
-- appointment.status/type = ORDINAL smallint.
--   AvailabilityStatus: AVAILABLE=0 ON_LEAVE=1 UNAVAILABLE=2
--   AppointmentStatus : PLANNED=0   DONE=1     CANCELLED=2
--   AppointmentType   : LOCAL=0     ONLINE=1
-- ============================================================

BEGIN;

-- Clean slate (safe to re-run)
TRUNCATE TABLE medical_notes, appointments, availabilities,
               patients, doctors, staff, users,
               specialities, departments RESTART IDENTITY CASCADE;

-- ---------- Departments ----------
INSERT INTO departments (id, code, name, description) VALUES
 (1, 'CARD', 'Cardiologie', 'Département des maladies cardiovasculaires'),
 (2, 'NEUR', 'Neurologie',  'Département du système nerveux'),
 (3, 'PED',  'Pédiatrie',   'Département de médecine des enfants');

-- ---------- Specialities ----------
INSERT INTO specialities (id, code, name, description, department_id) VALUES
 (1, 'CARD-GEN', 'Cardiologie générale',           'Consultations et suivi cardiaque',            1),
 (2, 'CARD-INT', 'Cardiologie interventionnelle',   'Angioplastie et cathétérisme',                1),
 (3, 'NEUR-GEN', 'Neurologie générale',             'Troubles neurologiques de l''adulte',         2),
 (4, 'NEUR-PED', 'Neuropédiatrie',                  'Neurologie de l''enfant',                     2),
 (5, 'PED-GEN',  'Pédiatrie générale',              'Suivi médical des enfants',                   3),
 (6, 'PED-URG',  'Urgences pédiatriques',           'Prise en charge urgente des enfants',         3);

-- ---------- Users (JOINED inheritance base table) ----------
-- password123 -> $2a$10$3wThc6z/B1I3KmMDnbkOH.q/ZPe7qP4kHjxCTgGe/xkm7sbEkVDOC
INSERT INTO users (id, email, password, first_name, last_name, role, is_active, created_at, updated_at) VALUES
 -- Admin
 (1,  'admin@clinique.fr',   '$2a$10$3wThc6z/B1I3KmMDnbkOH.q/ZPe7qP4kHjxCTgGe/xkm7sbEkVDOC', 'Sofia',   'Benali',   'ADMIN',   true, '2026-07-01 09:00:00', '2026-07-01 09:00:00'),
 -- Doctors
 (2,  'dr.hassani@clinique.fr','$2a$10$3wThc6z/B1I3KmMDnbkOH.q/ZPe7qP4kHjxCTgGe/xkm7sbEkVDOC', 'Youssef', 'El Hassani','DOCTOR', true, '2026-07-01 09:00:00', '2026-07-01 09:00:00'),
 (3,  'dr.tazi@clinique.fr',  '$2a$10$3wThc6z/B1I3KmMDnbkOH.q/ZPe7qP4kHjxCTgGe/xkm7sbEkVDOC', 'Nadia',   'Tazi',     'DOCTOR',  true, '2026-07-01 09:00:00', '2026-07-01 09:00:00'),
 (4,  'dr.moreau@clinique.fr','$2a$10$3wThc6z/B1I3KmMDnbkOH.q/ZPe7qP4kHjxCTgGe/xkm7sbEkVDOC', 'Julien',  'Moreau',   'DOCTOR',  true, '2026-07-01 09:00:00', '2026-07-01 09:00:00'),
 (5,  'dr.amrani@clinique.fr','$2a$10$3wThc6z/B1I3KmMDnbkOH.q/ZPe7qP4kHjxCTgGe/xkm7sbEkVDOC', 'Leila',   'Amrani',   'DOCTOR',  true, '2026-07-01 09:00:00', '2026-07-01 09:00:00'),
 (6,  'dr.bernard@clinique.fr','$2a$10$3wThc6z/B1I3KmMDnbkOH.q/ZPe7qP4kHjxCTgGe/xkm7sbEkVDOC','Thomas',  'Bernard',  'DOCTOR',  true, '2026-07-01 09:00:00', '2026-07-01 09:00:00'),
 -- Staff
 (7,  'staff.karimi@clinique.fr','$2a$10$3wThc6z/B1I3KmMDnbkOH.q/ZPe7qP4kHjxCTgGe/xkm7sbEkVDOC','Imane',  'Karimi',   'STAFF',   true, '2026-07-01 09:00:00', '2026-07-01 09:00:00'),
 (8,  'staff.dupont@clinique.fr','$2a$10$3wThc6z/B1I3KmMDnbkOH.q/ZPe7qP4kHjxCTgGe/xkm7sbEkVDOC','Marie',  'Dupont',   'STAFF',   true, '2026-07-01 09:00:00', '2026-07-01 09:00:00'),
 (9,  'staff.said@clinique.fr','$2a$10$3wThc6z/B1I3KmMDnbkOH.q/ZPe7qP4kHjxCTgGe/xkm7sbEkVDOC',  'Omar',   'Saïd',     'STAFF',   true, '2026-07-01 09:00:00', '2026-07-01 09:00:00'),
 -- Patients
 (10, 'patient.alaoui@mail.com','$2a$10$3wThc6z/B1I3KmMDnbkOH.q/ZPe7qP4kHjxCTgGe/xkm7sbEkVDOC', 'Karim',  'Alaoui',   'PATIENT', true, '2026-07-01 09:00:00', '2026-07-01 09:00:00'),
 (11, 'patient.benkiran@mail.com','$2a$10$3wThc6z/B1I3KmMDnbkOH.q/ZPe7qP4kHjxCTgGe/xkm7sbEkVDOC','Fatima','Benkirane','PATIENT', true, '2026-07-01 09:00:00', '2026-07-01 09:00:00'),
 (12, 'patient.martin@mail.com','$2a$10$3wThc6z/B1I3KmMDnbkOH.q/ZPe7qP4kHjxCTgGe/xkm7sbEkVDOC', 'Lucas',  'Martin',   'PATIENT', true, '2026-07-01 09:00:00', '2026-07-01 09:00:00'),
 (13, 'patient.zahra@mail.com','$2a$10$3wThc6z/B1I3KmMDnbkOH.q/ZPe7qP4kHjxCTgGe/xkm7sbEkVDOC',  'Zahra',  'Idrissi',  'PATIENT', true, '2026-07-01 09:00:00', '2026-07-01 09:00:00'),
 (14, 'patient.petit@mail.com','$2a$10$3wThc6z/B1I3KmMDnbkOH.q/ZPe7qP4kHjxCTgGe/xkm7sbEkVDOC',  'Emma',   'Petit',    'PATIENT', true, '2026-07-01 09:00:00', '2026-07-01 09:00:00'),
 (15, 'patient.nasri@mail.com','$2a$10$3wThc6z/B1I3KmMDnbkOH.q/ZPe7qP4kHjxCTgGe/xkm7sbEkVDOC',  'Mehdi',  'Nasri',    'PATIENT', true, '2026-07-01 09:00:00', '2026-07-01 09:00:00'),
 (16, 'patient.durand@mail.com','$2a$10$3wThc6z/B1I3KmMDnbkOH.q/ZPe7qP4kHjxCTgGe/xkm7sbEkVDOC', 'Chloé',  'Durand',   'PATIENT', true, '2026-07-01 09:00:00', '2026-07-01 09:00:00');

-- ---------- Doctors ----------
INSERT INTO doctors (user_id, registration, title, speciality_id) VALUES
 (2, 'RPPS-100201', 'Cardiologue',        1),
 (3, 'RPPS-100202', 'Cardiologue',        2),
 (4, 'RPPS-100203', 'Neurologue',         3),
 (5, 'RPPS-100204', 'Pédiatre',           5),
 (6, 'RPPS-100205', 'Pédiatre urgentiste',6);

-- ---------- Staff ----------
INSERT INTO staff (user_id, position) VALUES
 (7, 'Réceptionniste'),
 (8, 'Secrétaire médicale'),
 (9, 'Infirmier');

-- ---------- Patients ----------
INSERT INTO patients (user_id, cin, birthdate, sex, phone, address, blood) VALUES
 (10, 'AB123456', '1985-03-12', 'M', '0612345678', '12 Rue des Fleurs, Casablanca',  'O_POSITIVE'),
 (11, 'CD234567', '1990-07-25', 'F', '0623456789', '45 Avenue Hassan II, Rabat',     'A_POSITIVE'),
 (12, 'EF345678', '1978-11-03', 'M', '0634567890', '8 Rue de Paris, Lyon',           'B_NEGATIVE'),
 (13, 'GH456789', '2001-01-19', 'F', '0645678901', '23 Boulevard Zerktouni, Casablanca','AB_POSITIVE'),
 (14, 'IJ567890', '1995-09-30', 'F', '0656789012', '5 Rue Victor Hugo, Marseille',   'O_NEGATIVE'),
 (15, 'KL678901', '1988-05-14', 'M', '0667890123', '17 Rue Mohammed V, Fès',         'A_NEGATIVE'),
 (16, 'MN789012', '2015-12-08', 'F', '0678901234', '3 Rue des Écoles, Paris',        'B_POSITIVE');

-- ---------- Availabilities (status: 0=AVAILABLE 1=ON_LEAVE 2=UNAVAILABLE) ----------
INSERT INTO availabilities (day, starttime, endtime, status, doctor_id) VALUES
 ('2026-07-20', '09:00:00', '12:00:00', 0, 2),
 ('2026-07-20', '14:00:00', '17:00:00', 0, 2),
 ('2026-07-21', '09:00:00', '12:00:00', 0, 2),
 ('2026-07-20', '10:00:00', '13:00:00', 0, 3),
 ('2026-07-22', '14:00:00', '18:00:00', 0, 3),
 ('2026-07-21', '09:00:00', '12:00:00', 1, 4),
 ('2026-07-23', '09:00:00', '12:00:00', 0, 4),
 ('2026-07-20', '08:00:00', '11:00:00', 0, 5),
 ('2026-07-24', '13:00:00', '17:00:00', 0, 5),
 ('2026-07-20', '18:00:00', '22:00:00', 0, 6),
 ('2026-07-25', '08:00:00', '14:00:00', 2, 6);

-- ---------- Appointments (status:0=PLANNED 1=DONE 2=CANCELLED ; type:0=LOCAL 1=ONLINE) ----------
INSERT INTO appointments (startat, endat, status, type, executor, doctor_id, patient_id) VALUES
 ('2026-07-20 09:00:00', '2026-07-20 09:30:00', 1, 0, 'Sofia Benali',  2, 10),
 ('2026-07-20 09:30:00', '2026-07-20 10:00:00', 0, 0, 'Imane Karimi',  2, 11),
 ('2026-07-21 09:00:00', '2026-07-21 09:45:00', 0, 1, 'Imane Karimi',  2, 12),
 ('2026-07-20 10:00:00', '2026-07-20 10:30:00', 1, 0, 'Marie Dupont',  3, 13),
 ('2026-07-22 14:00:00', '2026-07-22 14:30:00', 0, 0, 'Marie Dupont',  3, 14),
 ('2026-07-23 09:00:00', '2026-07-23 09:30:00', 0, 1, 'Omar Saïd',     4, 15),
 ('2026-07-20 08:00:00', '2026-07-20 08:30:00', 1, 0, 'Omar Saïd',     5, 16),
 ('2026-07-24 13:00:00', '2026-07-24 13:30:00', 0, 0, 'Imane Karimi',  5, 10),
 ('2026-07-20 18:30:00', '2026-07-20 19:00:00', 2, 0, 'Marie Dupont',  6, 16);

-- ---------- Medical notes (for DONE appointments) ----------
INSERT INTO medical_notes (content, locked, doctor_id, appointment_id) VALUES
 ('Tension artérielle normale. Contrôle recommandé dans 6 mois.', true,  2, 1),
 ('ECG sans anomalie. Poursuite du traitement actuel.',           true,  3, 4),
 ('Enfant en bonne santé. Vaccins à jour.',                       false, 5, 7);

-- ---------- Keep IDENTITY sequences in sync with explicit ids ----------
SELECT setval(pg_get_serial_sequence('users','id'),          (SELECT MAX(id) FROM users));
SELECT setval(pg_get_serial_sequence('departments','id'),    (SELECT MAX(id) FROM departments));
SELECT setval(pg_get_serial_sequence('specialities','id'),   (SELECT MAX(id) FROM specialities));
SELECT setval(pg_get_serial_sequence('availabilities','id'), (SELECT MAX(id) FROM availabilities));
SELECT setval(pg_get_serial_sequence('appointments','id'),   (SELECT MAX(id) FROM appointments));
SELECT setval(pg_get_serial_sequence('medical_notes','id'),  (SELECT MAX(id) FROM medical_notes));

COMMIT;
