CREATE TABLE Topic (
    ID INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL, 
    Argomento varchar(20) NOT NULL CHECK (Argomento IN ('Economia', 'Politica', 'Medicina', 'Salute e Cultura', 'Cronaca', 'Scienza e Tecnologia', 'Sport'))
);

CREATE TABLE Result (
    ID INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL, 
    Validata INTEGER NOT NULL, 
    Tipologia varchar(6) NOT NULL CHECK (Tipologia IN ('Fake', 'Vera', 'Dubbia')), 
    Nota varchar(50) NOT NULL, 
    Motivazione varchar(50) NOT NULL
);

CREATE TABLE ContenutoMultimediale (
    ID INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
    Tipo varchar(10) NOT NULL
);

CREATE TABLE Commento (
    ID INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
    Testo varchar(50) NOT NULL
);

CREATE TABLE News (
    Titolo varchar(20) NOT NULL, 
    Autore TEXT varcar(20) NOT NULL, 
    IdTopic INTEGER NOT NULL, 
    IdContenuto INTEGER NOT NULL,
    IdCommento INTEGER NOT NULL,
    IdResult INTEGER NOT NULL,
    Tipologia varchar(20) NOT NULL CHECK (Tipologia IN ('blog', 'social media', 'giornale online', 'piattaforma di streaming')),
    Nome_Fonte varchar(20) NOT NULL,
    Url TEXT varchar(30) NULL,
    Data varchar(10) NOT NULL, 
    ContenutoTestuale varchar(200) NOT NULL,
    PRIMARY KEY (Titolo, Autore),
    FOREIGN KEY (IdTopic) REFERENCES Topic(ID),
    FOREIGN KEY (IdContenuto) REFERENCES ContenutoMultimediale(ID),
    FOREIGN KEY (IdCommento) REFERENCES Commento(ID),
    FOREIGN KEY (IdResult) REFERENCES Result(ID)
);

CREATE TABLE Esperto (
    CF varchar(16) PRIMARY KEY NOT NULL CHECK (LENGTH(CF) = 16),
    Nome varchar(20) NOT NULL,
    Cognome varchar(20) NOT NULL,
    Esperto INTEGER NOT NULL
);


--POPOLAMENTO 
-- 1. Topic
INSERT INTO Topic (Argomento) VALUES
('Economia'),
('Politica'),
('Medicina'),
('Salute e Cultura'),
('Cronaca'),
('Scienza e Tecnologia'),
('Sport');

-- 2. Result (Validata: 0/1; Tipologia in 'Fake', 'Vera', 'Dubbia')
INSERT INTO Result (Validata, Tipologia, Nota, Motivazione) VALUES
(1, 'Vera', 'Confermata da ISTAT', 'Dati ufficiali pubblicati'),
(1, 'Fake', 'Bufala ricorrente', 'Nessuna fonte medica attendibile'),
(0, 'Dubbia', 'In attesa di verifica', 'Dichiarazione parziale da chiarire'),

-- 3. ContenutoMultimediale
INSERT INTO ContenutoMultimediale (Tipo) VALUES
('Immagine'),
('Video'),
('Grafico'),
('Audio');

-- 4. Commento 
INSERT INTO Commento (Testo) VALUES
('Dati molto chiari e utili.'),
('Solita notizia sensazionalistica.'),
('Serve una fonte primaria.'),
('Ottima analisi sul match.');

-- 5. News
INSERT INTO News (Titolo, Autore, IdTopic, IdContenuto, IdCommento, IdResult, Tipologia, Nome_Fonte, Url, Data, ContenutoTestuale) VALUES
('Inflazione in calo', 'Marco Rossi', 1, 3, 1, 1, 'giornale online', 'Sole24Ore', 'https://esempio.it/1', '2026-10-12', 'L indice dei prezzi al consumo registra una leggera flessione su base annua.'),
('Cura miracolosa', 'Anonimo', 3, 2, 2, 2, 'social media', 'PostVirale', NULL, '2026-10-15', 'Circola un video che promette la guarigione immediata senza alcuna prova clinica.'),
('Riforma fiscale', 'Elena Conti', 2, 1, 3, 3, 'blog', 'BlogPolitica', 'https://esempio.it/3', '2026-11-02', 'Bozza ancora in discussione in commissione, mancano i testi definitivi.'),
('Vittoria in trasferta', 'Luca Verdi', 7, 2, 4, 1, 'piattaforma di streaming', 'SportChannel', 'https://esempio.it/4', '2026-11-10', 'Successo esterno per due a zero con doppietta nella ripresa.'),
('Spread in aumento', 'Giulia Conti', 1, 3, 1, 1, 'giornale online', 'FinanzaOggi', 'https://esempio.it/5', '2026-09-18', 'Il differenziale tra BTP e Bund sale leggermente dopo le aste dei titoli di Stato.'),
('Vaccino anti-influenza', 'Paolo Neri', 3, 1, 3, 1, 'giornale online', 'SaluteNews', 'https://esempio.it/6', '2026-10-20', 'Disponibili le nuove dosi stagionali per le categorie a rischio e gli anziani.'),
('Rimedio magico', 'Utente99', 3, 2, 2, 2, 'social media', 'TikTrend', NULL, '2026-11-05', 'Un post sostiene che bere acqua e limone a digiuno elimina ogni virus in un giorno.'),
('Nuovo chip AI', 'Sara Bianchi', 6, 3, 4, 1, 'blog', 'TechPulse', 'https://esempio.it/7', '2026-11-12', 'Presentato un processore a basso consumo pensato per modelli di intelligenza artificiale.'),
('Sonda su Marte', 'Davide Riva', 6, 2, 1, 3, 'piattaforma di streaming', 'ScienceCast', 'https://esempio.it/8', '2026-08-30', 'Alcune fonti parlano di una scoperta sul sottosuolo, ma mancano conferme ufficiali.'),
('Incendio in deposito', 'Chiara Moro', 5, 1, 2, 1, 'giornale online', 'CronacaLocale', 'https://esempio.it/9', '2026-11-15', 'Vigili del fuoco al lavoro tutta la notte per mettere in sicurezza un capannone.'),
('Allarme falso furti', 'Marco Blu', 5, 1, 2, 2, 'social media', 'GruppoQuartiere', NULL, '2026-10-28', 'Circola una voce su una banda inesistente che agisce di giorno nel centro città.'),
('Dibattito in aula', 'Anna Gallo', 2, 4, 3, 1, 'piattaforma di streaming', 'CameraLive', 'https://esempio.it/10', '2026-09-25', 'Prosegue la discussione generale sul disegno di legge relativo ai trasporti.'),
('Mostra d arte moderna', 'Sofia Ferri', 4, 1, 4, 1, 'blog', 'CulturaViva', 'https://esempio.it/11', '2026-10-03', 'Aperta al pubblico la rassegna dedicata alle avanguardie del Novecento.'),
('Dieta senza carboidrati', 'Alex Riva', 4, 3, 2, 2, 'social media', 'FitViral', NULL, '2026-11-08', 'Un reel afferma che eliminare del tutto i carboidrati fa perdere dieci chili in una settimana.'),
('Mercato del lavoro', 'Lorenzo Costa', 1, 3, 1, 3, 'giornale online', 'LavoroNews', 'https://esempio.it/12', '2026-07-14', 'Stime preliminari sull occupazione giovanile in attesa dei dati definitivi.'),
('Record sui 100 metri', 'Matteo Conti', 7, 2, 4, 2, 'piattaforma di streaming', 'AtleticaTV', 'https://esempio.it/13', '2026-08-19', 'Prestazione cronometrica omologata durante il meeting internazionale.'),
('Gol annullato VAR', 'Fede Rossi', 7, 2, 4, 2, 'social media', 'SportMemes', NULL, '2026-11-14', 'Un video manipolato fa credere che il gol fosse regolare nonostante il fuorigioco netto.'),
('Vecchia tassa auto', 'Luigi Verdi', 2, 1, 3, 2, 'blog', 'Passaparola', NULL, '2025-04-10', 'Rilanciata una presunta nuova imposta mai approvata e risalente a diversi anni fa.'),
('Cura per calvizie', 'Elena Neri', 3, 1, 2, 2, 'social media', 'BeautyFake', NULL, '2024-06-22', 'Promessa di ricrescita totale in sette giorni con una lozione senza basi scientifiche.'),
('Riforma pensioni', 'Giorgio Sala', 1, 3, 1, 1, 'giornale online', 'EconomiaOggi', 'https://esempio.it/14', '2025-02-11', 'Pubblicato il testo con i requisiti anagrafici e contributivi per l uscita anticipata.');

-- 6. Esperto
INSERT INTO Esperto (CF, Nome, Cognome, Esperto) VALUES
('RSSMRA85M01H501Z', 'Mario', 'Rossi', 1),
('BNCNNA90A41F205X', 'Anna', 'Bianchi', 1),
('VRDLCA88C15L219K', 'Luca', 'Verdi', 0);



--QUERY
-- a. Il numero di news classificate come false (fake) per ciascun valore dell’etichetta Topic pubblicate nell’ultimo anno
SELECT t.Argomento, COUNT(*) AS Totale_Fake
FROM Topic t
JOIN News n ON t.ID = n.IdTopic
JOIN Result r ON n.IdResult = r.ID
WHERE r.Tipologia = 'Fake'
  AND n.Data >= '2025-11-26'
GROUP BY t.Argomento;

-- b. Il numero di news analizzate da un certo esperto senior di cui siano stati forniti il nome ed il cognome
SELECT e.Nome, e.Cognome, COUNT(*) AS Totale
FROM News n
JOIN Esperto e ON n.CF_Esperto = e.CF
WHERE e.Nome = 'Mario'
  AND e.Cognome = 'Rossi'
  AND e.Esperto = 1
GROUP BY e.CF, e.Nome, e.Cognome;

-- c. Dato un argomento (Topic) e un periodo di pubblicazione, il numero delle news classificate come fake per ogni singola motivazione (“contenuto fabbricato”, “contenuto manipolato”, ..., “satira o parodia”)
SELECT r.Motivazione, COUNT(*) AS Totale_Fake
FROM News n
JOIN Topic t ON n.IdTopic = t.ID
JOIN Result r ON n.IdResult = r.ID
WHERE t.Argomento = 'Medicina'
  AND r.Tipologia = 'Fake'
  AND n.Data BETWEEN '2026-01-01' AND '2026-11-26'
GROUP BY r.Motivazione;

-- d. Il nominativo dell’operatore senior che ha effettuato il maggior numero di validazioni nell’ultimo mese delle news di tipo “fake”
SELECT e.Nome, e.Cognome, COUNT(*) AS Totale_Validazioni
FROM News n
JOIN Esperto e ON n.CF_Esperto = e.CF
JOIN Result r ON n.IdResult = r.ID
WHERE r.Tipologia = 'Fake'
  AND r.Validata = 1
  AND e.Esperto = 1
  AND n.Data >= '2026-10-26'
GROUP BY e.CF, e.Nome, e.Cognome
ORDER BY Totale_Validazioni DESC;

-- e. Tutte le news con etichetta pubblicate nel periodo settembre - novembre 2026
SELECT *
FROM News
WHERE Data BETWEEN '2026-09-01' AND '2026-11-30';

-- f. Tutti i contenuti multimediali per un dato dominio
SELECT cm.*
FROM ContenutoMultimediale cm
JOIN News n ON n.IdContenuto = cm.ID
WHERE n.Nome_Fonte = 'FinanzaOggi';

-- g. La lista di tutte le news che hanno un’etichettatura provvisoria e, per ciascuna news, il nominativo dell’esperto junior che ha assegnato l'etichetta
SELECT n.Titolo, n.Autore, e.Nome, e.Cognome
FROM News n
JOIN Result r ON n.IdResult = r.ID
JOIN Esperto e ON n.CF_Esperto = e.CF
WHERE r.Validata = 0
  AND e.Esperto = 0;

-- h. Per un topic dato, la lista di news (URL, fonte, titolo e autore) che ancora non hanno ricevuto etichettatura
SELECT n.Url, n.Nome_Fonte, n.Titolo, n.Autore
FROM News n
JOIN Topic t ON n.IdTopic = t.ID
WHERE t.Argomento = 'Economia'
  AND n.IdResult IS NULL;

-- i. Il numero di news fake per ciascuna delle possibili motivazioni ordinando il risultato per numero decrescente di news
SELECT r.Motivazione, COUNT(*) AS Totale_Fake
FROM News n
JOIN Result r ON n.IdResult = r.ID
WHERE r.Tipologia = 'Fake'
GROUP BY r.Motivazione
ORDER BY Totale_Fake DESC;

--  j. Per ciascun topic il numero medio di commenti che hanno ricevuto le news false relative a quel topic
SELECT t.Argomento, AVG(Num_Commenti) AS Media_Commenti
FROM Topic t
JOIN News n ON t.ID = n.IdTopic
JOIN Result r ON n.IdResult = r.ID
JOIN (
    SELECT Titolo, Autore, COUNT(*) AS Num_Commenti
    FROM News_Commento
    GROUP BY Titolo, Autore
) c ON c.Titolo = n.Titolo AND c.Autore = n.Autore
WHERE r.Tipologia = 'Fake'
GROUP BY t.Argomento;

-- k. Il dominio che ha il maggior numero di news vere ed il dominio con il minor numero di news false
SELECT Nome_Fonte AS Dominio, 'Max_Vere' AS Tipo_Record, COUNT(*) AS Totale
FROM News n
JOIN Result r ON n.IdResult = r.ID
WHERE r.Tipologia = 'Vera'
GROUP BY Nome_Fonte
ORDER BY Totale DESC

UNION

SELECT Nome_Fonte AS Dominio, 'Min_Fake' AS Tipo_Record, COUNT(*) AS Totale
FROM News n
JOIN Result r ON n.IdResult = r.ID
WHERE r.Tipologia = 'Fake'
GROUP BY Nome_Fonte
ORDER BY Totale ASC;