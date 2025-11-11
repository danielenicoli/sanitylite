-- ==========================
-- REPARTI
-- ==========================
INSERT INTO reparti (nome) VALUES
('Cardiologia'),
('Neurologia'),
('Ortopedia'),
('Pediatria');

-- ==========================
-- PAZIENTI
-- ==========================
INSERT INTO pazienti (nome, cognome, codice_fiscale, data_nascita, telefono, password) VALUES
('Luca', 'Rossi', 'RSSLCU80A01F205X', '1980-01-01', '3331234567', '5e884898da28047151d0e56f8dc6292773603d0d6aabbdd62a11ef721d1542d8'),
('Maria', 'Bianchi', 'BNCMRA85B41H501Y', '1985-02-10', '3332345678', '5e884898da28047151d0e56f8dc6292773603d0d6aabbdd62a11ef721d1542d8'),
('Giovanni', 'Verdi', 'VRDGNN90C22L219Z', '1990-03-22', '3333456789', '5e884898da28047151d0e56f8dc6292773603d0d6aabbdd62a11ef721d1542d8'),
('Sara', 'Neri', 'NRSARA95D15F205W', '1995-04-15', '3334567890', '5e884898da28047151d0e56f8dc6292773603d0d6aabbdd62a11ef721d1542d8'),
('Alessandro', 'Gialli', 'GLLALX88E12G219V', '1988-05-12', '3335678901', '5e884898da28047151d0e56f8dc6292773603d0d6aabbdd62a11ef721d1542d8');

-- ==========================
-- OPERATORI
-- ==========================
INSERT INTO operatori (nome, cognome, ruolo, email, password, reparto_id, attivo, immagine_profilo) VALUES
('Marco', 'Rossi', 'Medico', 'marco.rossi@sanitylite.gov.it', '5e884898da28047151d0e56f8dc6292773603d0d6aabbdd62a11ef721d1542d8', 1, 1, 'marco_rossi.jpg'),
('Elena', 'Bianchi', 'Medico', 'elena.bianchi@sanitylite.gov.it', '5e884898da28047151d0e56f8dc6292773603d0d6aabbdd62a11ef721d1542d8', 2, 1, NULL),
('Paolo', 'Verdi', 'Infermiere', 'paolo.verdi@sanitylite.gov.it', '5e884898da28047151d0e56f8dc6292773603d0d6aabbdd62a11ef721d1542d8', 1, 1, 'paolo_verdi.png'),
('Anna', 'Neri', 'Infermiere', 'anna.neri@sanitylite.gov.it', '5e884898da28047151d0e56f8dc6292773603d0d6aabbdd62a11ef721d1542d8', 3, 0, NULL),
('Luca', 'Gialli', 'Medico', 'luca.gialli@sanitylite.gov.it', '5e884898da28047151d0e56f8dc6292773603d0d6aabbdd62a11ef721d1542d8', 4, 1, 'luca_gialli.jpg');

-- ==========================
-- PRESTAZIONI
-- ==========================
INSERT INTO prestazioni (nome, costo_privato, costo_ssn, reparto_id) VALUES
('Elettrocardiogramma', 50.00, 20.00, 1),
('Ecocardiogramma', 120.00, 50.00, 1),
('Visita cardiologica', 80.00, 30.00, 1),
('Visita neurologica', 90.00, 35.00, 2),
('Visita ortopedica', 80.00, 30.00, 3),
('Radiografia articolare', 50.00, 20.00, 3),
('Visita pediatrica', 70.00, 30.00, 4),
('Vaccinazione', 30.00, 0.00, 4);

-- ==========================
-- PRESTAZIONI ESEGUITE
-- ==========================
INSERT INTO prestazioni_eseguite (prestazione_id, paziente_id, medico_id, data_esecuzione, referto) VALUES
(1, 4, 1, '2025-11-01 09:00:00', NULL),
(7, 4, 1, '2025-11-05 10:45:00', 'Visita pediatrica: parametri vitali nei limiti, crescita regolare'),
(7, 3, 5, '2025-11-11 15:30:00', 'Visita pediatrica: parametri vitali nei limiti, crescita regolare'),
(7, 3, 5, '2025-11-03 09:30:00', 'Visita pediatrica: parametri vitali nei limiti, crescita regolare'),
(2, 2, 1, '2025-11-02 10:30:00', 'Ecocardiogramma normale, nessuna anomalia strutturale evidente'),
(4, 3, 2, '2025-11-03 11:15:00', 'Visita neurologica: riflessi normali, motricità e sensibilità regolari'),
(3, 5, 1, '2025-11-07 11:50:00', NULL),
(5, 4, 4, '2025-11-04 14:00:00', 'Visita ortopedica: mobilità articolare buona, nessun dolore riferito'),
(7, 5, 5, '2025-11-05 09:45:00', 'Visita pediatrica: parametri vitali nei limiti, crescita regolare'),
(8, 3, 5, '2025-11-06 10:00:00', 'Vaccinazione somministrata correttamente, nessuna reazione avversa'),
(3, 2, 1, '2025-11-07 11:30:00', 'Visita cardiologica: pressione arteriosa e frequenza cardiaca nella norma');