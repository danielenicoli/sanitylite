-- ==========================
-- PAZIENTI
-- ==========================
CREATE TABLE pazienti (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    cognome VARCHAR(50) NOT NULL,
    codice_fiscale VARCHAR(16) UNIQUE NOT NULL,
    data_nascita DATE NOT NULL,
    telefono VARCHAR(20),
    password CHAR(64) NOT NULL
);

-- ==========================
-- REPARTI
-- ==========================
CREATE TABLE reparti (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) UNIQUE NOT NULL
);

-- ==========================
-- OPERATORI
-- ==========================
CREATE TABLE operatori (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    cognome VARCHAR(50) NOT NULL,
    ruolo ENUM('Medico','Infermiere') NOT NULL,
    email VARCHAR(100) UNIQUE,
    password CHAR(64) NOT NULL,
    immagine_profilo VARCHAR(100),
    reparto_id INT,
    attivo TINYINT(1) DEFAULT 1,
    FOREIGN KEY (reparto_id) REFERENCES reparti(id)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);



-- ==========================
-- PRESTAZIONI
-- ==========================
CREATE TABLE prestazioni (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    costo_privato DECIMAL(8,2),
    costo_ssn DECIMAL(8,2),
    reparto_id INT NOT NULL,
    FOREIGN KEY (reparto_id) REFERENCES reparti(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- ==========================
-- PRESTAZIONI ESEGUITE
-- ==========================
CREATE TABLE prestazioni_eseguite (
    id INT AUTO_INCREMENT PRIMARY KEY,
    prestazione_id INT NOT NULL,
    paziente_id INT NOT NULL,
    medico_id INT NOT NULL,
    data_esecuzione DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    referto TEXT,
    FOREIGN KEY (prestazione_id) REFERENCES prestazioni(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    FOREIGN KEY (paziente_id) REFERENCES pazienti(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (medico_id) REFERENCES operatori(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);