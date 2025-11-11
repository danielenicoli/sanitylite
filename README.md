### Query 1
Mostrare tutti i pazienti in ordine alfabetico per cognome e nome

```sql
SELECT cognome, nome, data_nascita
FROM pazienti
ORDER BY cognome, nome;
```

#### Tabella
| Cognome  | Nome       | Data di nascita |
|----------|------------|-----------------|
| Bianchi  | Maria      | 1985-02-10      |
| Gialli   | Alessandro | 1988-05-12      |
| Neri     | Sara       | 1995-04-15      |
| Rossi    | Luca       | 1980-01-01      |
| Verdi    | Giovanni   | 1990-03-22      |


### Query 2
Mostrare cognome e nome degli operatori attivi (con relativo ruolo) che non hanno ancora impostato un'immagine di profilo (campo immagine è `NULL`)

```sql
SELECT cognome, nome, ruolo
FROM operatori
WHERE attivo = 1
  AND immagine_profilo IS NULL;
```

#### Tabella
| Cognome | Nome  | Ruolo  |
|---------|-------|--------|
| Bianchi | Elena | Medico |


### Query 3
Mostrare il nome delle prestazioni e il reparto in cui sono erogate

```sql
SELECT pr.nome AS prestazione, r.nome AS reparto
FROM prestazioni pr
JOIN reparti r ON pr.reparto_id = r.id;
```

#### Tabella
| Prestazione            | Reparto     |
|------------------------|-------------|
| Elettrocardiogramma    | Cardiologia |
| Ecocardiogramma        | Cardiologia |
| Visita cardiologica    | Cardiologia |
| Visita neurologica     | Neurologia  |
| Visita ortopedica      | Ortopedia   |
| Radiografia articolare | Ortopedia   |
| Visita pediatrica      | Pediatria   |
| Vaccinazione           | Pediatria   |


### Query 4
Mostrare tutti i diversi pazienti visitati dal dott. Marco Rossi

```sql
SELECT DISTINCT p.nome, p.cognome
FROM prestazioni_eseguite pe
JOIN pazienti p ON pe.paziente_id = p.id
JOIN operatori o ON pe.medico_id = o.id
WHERE o.nome = 'Marco' AND o.cognome = 'Rossi';
```

#### Tabella
| Nome       | Cognome |
|------------|---------|
| Sara       | Neri    |
| Maria      | Bianchi |
| Alessandro | Gialli  |


### Query 5
Visualizzare la data e il nome delle prestazioni non ancora refertate, ordinate in modo FIFO (le più vecchie prima)

```sql
SELECT pe.data_esecuzione, pr.nome AS prestazione
FROM prestazioni_eseguite pe
JOIN prestazioni pr ON pe.prestazione_id = pr.id
WHERE pe.referto IS NULL
ORDER BY pe.data_esecuzione ASC;
```

#### Tabella
| Data Esecuzione      | Prestazione          |
|----------------------|----------------------|
| 2025-11-01 09:00:00  | Elettrocardiogramma  |
| 2025-11-07 11:50:00  | Visita cardiologica  |


### Query 6
Visualizzare i cognomi e i nomi dei pazienti che non hanno mai eseguito prestazioni

```sql
SELECT nome, cognome
FROM pazienti p
LEFT JOIN prestazioni_eseguite pe ON p.id = pe.paziente_id
WHERE pe.id IS NULL;
```

#### Tabella
| Nome | Cognome |
|------|---------|
| Luca | Rossi   |


### Query 7
Per ogni paziente, calcolare il numero di prestazioni che ha eseguito

```sql
SELECT p.nome, p.cognome, COUNT(pe.id) AS numero_prestazioni
FROM pazienti p
LEFT JOIN prestazioni_eseguite pe ON p.id = pe.paziente_id
GROUP BY p.id
ORDER BY numero_prestazioni DESC;
```

#### Tabella
| Nome       | Cognome | Numero prestazioni |
|------------|---------|--------------------|
| Giovanni   | Verdi   | 2                  |
| Alessandro | Gialli  | 2                  |
| Maria      | Bianchi | 2                  |
| Sara       | Neri    | 2                  |
| Luca       | Rossi   | 0                  |


### Query 8
Visualizzare le due prestazioni più erogate

```sql
SELECT pr.nome AS prestazione, COUNT(pe.id) AS numero_esecuzioni
FROM prestazioni_eseguite pe
JOIN prestazioni pr ON pe.prestazione_id = pr.id
GROUP BY pr.id
ORDER BY numero_esecuzioni DESC
LIMIT 2;
```

#### Tabella
| Prestazione         | Numero esecuzioni |
|---------------------|-------------------|
| Visita pediatrica   | 4                 |
| Visita cardiologica | 2                 |


### Query 9
Calcolare il costo medio di una prestazione cardiologica (sia in regime privato che in regime SSN)

```sql
SELECT 
    AVG(costo_privato) AS costo_medio_privato,
    AVG(costo_ssn) AS costo_medio_ssn
FROM prestazioni pr
JOIN reparti r ON pr.reparto_id = r.id
WHERE r.nome = 'Cardiologia';
```

#### Tabella
| Costo medio privato | Costo medio SSN |
| ------------------- | --------------- |
| 83.33               | 33.33           |