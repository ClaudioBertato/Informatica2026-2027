    CREATE TABLE Auto(
        Targa varchar(7) PRIMARY KEY, 
        Marca varchar(25),
        Cilindrata integer check (Cilindrata < 10000 AND Cilindrata >= 0),
        Potenza integer check (potenza >= 0),
        Codf  varchar(16) REFERENCES Proprietari(CodF),
        CodAss varchar(16)
        );

        CREATE TABLE Proprietari(
        CodF varchar(16) PRIMARY KEY,
        Nome varchar(30),
        Residenza varchar(30)
        );

        CREATE TABLE Assicurazioni(
        CodAss  varchar(16) PRIMARY KEY,
        Nome varchar(30),
        Sede varchar(100)
        );

        CREATE TABLE Sinistro(
        CodS varchar(10) PRIMARY KEY,
        Località varchar(50),
        Data varchar(10)
        );

        CREATE TABLE AutoCoinvolte(
            Cods varchar(10) REFERENCES Sinistro (Cods),
            Targa varchar(7) REFERENCES Auto(Targa),
            ImportoDelDanno integer,
            PRIMARY KEY(Cods, Targa)
        );


 INSERT INTO Proprietari (CodF, Nome, Residenza) VALUES
            ('RSSMRA85M01L736X', 'Mario Rossi', 'Venezia'),
            ('BNCGVR90A41L736K', 'Giulia Bianchi', 'Mestre'),
            ('VRDLCA88H12L736W', 'Luca Verdi', 'Padova'),
            ('FRRNTN95D55L736P', 'Martina Ferrari', 'Treviso'),
            ('ESPMRC82C03L736Y', 'Marco Esposito', 'Verona'),
            ('RMCCHR99E62L736Q', 'Chiara Romano', 'Vicenza'),
            ('CLMFNC91L19L736Z', 'Francesco Colombo', 'Mira'),
            ('RCCSRA97M48L736B', 'Sara Ricci', 'Mirano'),
            ('MRLDVT84S27L736H', 'Davide Marino', 'Spinea'),
            ('GRCELN93P64L736J', 'Elena Greco', 'Jesolo'),
            ('CNTLNZ89B08L736M', 'Lorenzo Conti', 'San Dona di Piave'),
            ('GLLGTT01T51L736N', 'Giorgia Galli', 'Chioggia'),
            ('CNTMTN87R14L736V', 'Matteo Conte', 'Dolo'),
            ('BRRFLC96A70L736C', 'Francesca Barbieri', 'Noale'),
            ('LMBFPP83E22L736D', 'Filippo Lombardi', 'Martellago'),
            ('MTTSLV94H68L736F', 'Silvia Moretti', 'Scorze'),
            ('RZZALS92M11L736G', 'Alessandro Rizzi', 'Quarto d Altino'),
            ('LOMBNC00C45L736S', 'Bianca Fontana', 'Moggliano Veneto'),
            ('SANTMS86P29L736T', 'Tommaso Santoro', 'Castelfranco Veneto'),
            ('MARVLT98D43L736U', 'Valentina Marchetti', 'Portogruaro');

        INSERT INTO Assicurazioni (CodAss, Nome, Sede) VALUES
            ('ASS001', 'Generali Italia', 'Piazza Duca degli Abruzzi 2, Trieste'),
            ('ASS002', 'UnipolSai', 'Via Stalingrado 45, Bologna'),
            ('ASS003', 'Allianz Direct', 'Corso Italia 23, Milano'),
            ('ASS004', 'AXA Assicurazioni', 'Corso Como 17, Milano'),
            ('ASS005', 'Reale Mutua', 'Via Corte d Appello 11, Torino'),
            ('ASS006', 'SARA', 'Via Po 20, Roma'),
            ('ASS007', 'Groupama Assicurazioni', 'Viale Cesare Pavese 385, Roma'),
            ('ASS008', 'Zurich Italia', 'Via Benigno Crespi 23, Milano'),
            ('ASS009', 'HDI Assicurazioni', 'Via Abruzzi 10, Roma'),
            ('ASS010', 'Helvetia Italia', 'Via G. B. Cassinis 21, Milano'),
            ('ASS011', 'Cattolica Assicurazioni', 'Lungadige Cangrande 16, Verona'),
            ('ASS012', 'Vittoria Assicurazioni', 'Via Ignazio Gardella 2, Milano'),
            ('ASS013', 'Nobis Assicurazioni', 'Viale Colleoni 21, Agrate Brianza'),
            ('ASS014', 'Quixa Assicurazioni', 'Via Stalingrado 45, Bologna'),
            ('ASS015', 'Prima Assicurazioni', 'Piazzale Loreto 17, Milano'),
            ('ASS016', 'Verti Assicurazioni', 'Via Brera 23, Milano'),
            ('ASS017', 'Arca Assicurazioni', 'Via del Fante 21, Verona'),
            ('ASS018', 'Itas Mutua', 'Piazza delle Donne Lavoratrici 2, Trento'),
            ('ASS019', 'Bene Assicurazioni', 'Via dei Mille 56, Torino'),
            ('ASS020', 'Tua Assicurazioni', 'Largo Toniolo 6, Roma');

        INSERT INTO Auto (Targa, Marca, Cilindrata, Potenza, Codf, CodAss) VALUES
            ('AB123CD', 'Fiat', 1242, 69, 'RSSMRA85M01L736X', 'ASS001'),
            ('EF456GH', 'Volkswagen', 1498, 150, 'RSSMRA85M01L736X', 'ASS002'),
            ('IJ789KL', 'Toyota', 1798, 122, 'VRDLCA88H12L736W', 'ASS003'),
            ('MN012OP', 'Ford', 1496, 150, 'FRRNTN95D55L736P', 'ASS004'),
            ('QR345ST', 'Alfa Romeo', 2198, 190, 'ESPMRC82C03L736Y', 'ASS005'),
            ('UV678WX', 'Peugeot', 2143, 170, 'RMCCHR99E62L736Q', 'ASS006'),
            ('YZ901AB', 'Renault', 1332, 140, 'CLMFNC91L19L736Z', 'ASS007'),
            ('CD234EF', 'BMW', 1995, 184, 'RCCSRA97M48L736B', 'ASS008'),
            ('GH567IJ', 'Audi', 1968, 150, 'MRLDVT84S27L736H', 'ASS009'),
            ('KL890MN', 'Mercedes-Benz', 1332, 136, 'GRCELN93P64L736J', 'ASS010'),
            ('OP123QR', 'Hyundai', 1598, 136, 'CNTLNZ89B08L736M', 'ASS011'),
            ('ST456UV', 'Kia', 1580, 141, 'GLLGTT01T51L736N', 'ASS012'),
            ('WX789YZ', 'Nissan', 1332, 158, 'CNTMTN87R14L736V', 'ASS013'),
            ('AB234CD', 'Opel', 1199, 130, 'BRRFLC96A70L736C', 'ASS014'),
            ('EF567GH', 'Jeep', 1332, 130, 'LMBFPP83E22L736D', 'ASS015'),
            ('IJ890KL', 'Dacia', 999, 100, 'MTTSLV94H68L736F', 'ASS016'),
            ('MN123OP', 'Skoda', 1498, 150, 'RZZALS92M11L736G', 'ASS017'),
            ('QR456ST', 'Seat', 999, 110, 'LOMBNC00C45L736S', 'ASS018'),
            ('UV789WX', 'Mazda', 1998, 122, 'SANTMS86P29L736T', 'ASS019'),
            ('YZ012AB', 'Volvo', 1969, 197, 'MARVLT98D43L736U', 'ASS020');

        INSERT INTO Sinistro (CodS, Località, Data) VALUES
            ('SIN001', 'Mestre', '20/01/02'),
            ('SIN002', 'Padova', '10/01/01'),
            ('SIN003', 'Treviso', '25/02/02'),
            ('SIN004', 'Venezia', '18/02/02'),
            ('SIN005', 'Mira', '03/03/02'),
            ('SIN006', 'Verona', '15/03/02'),
            ('SIN007', 'Vicenza', '29/03/02'),
            ('SIN008', 'Mirano', '10/04/02'),
            ('SIN009', 'Spinea', '22/04/02'),
            ('SIN010', 'Jesolo', '05/05/02'),
            ('SIN011', 'Chioggia', '19/05/02'),
            ('SIN012', 'Dolo', '02/06/02'),
            ('SIN013', 'Noale', '14/06/02'),
            ('SIN014', 'Martellago', '01/07/02'),
            ('SIN015', 'Scorze', '17/07/02'),
            ('SIN016', 'San Dona di Piave', '08/08/02'),
            ('SIN017', 'Quarto d Altino', '24/08/02'),
            ('SIN018', 'Moggliano Veneto', '09/09/02'),
            ('SIN019', 'Castelfranco Veneto', '27/09/02'),
            ('SIN020', 'Portogruaro', '14/10/02');

        INSERT INTO AutoCoinvolte (Cods, Targa, ImportoDelDanno) VALUES
            ('SIN001', 'UV678WX', 1200),
            ('SIN001', 'AB123CD', 1850),
            ('SIN002', 'IJ789KL', 950),
            ('SIN003', 'MN012OP', 2400),
            ('SIN004', 'QR345ST', 3100),
            ('SIN005', 'UV678WX', 780),
            ('SIN006', 'YZ901AB', 1600),
            ('SIN007', 'CD234EF', 4200),
            ('SIN008', 'GH567IJ', 1450),
            ('SIN009', 'KL890MN', 2150),
            ('SIN010', 'OP123QR', 650),
            ('SIN011', 'ST456UV', 1900),
            ('SIN012', 'WX789YZ', 2750),
            ('SIN013', 'AB234CD', 890),
            ('SIN014', 'EF567GH', 1320),
            ('SIN015', 'IJ890KL', 540),
            ('SIN016', 'MN123OP', 3600),
            ('SIN017', 'QR456ST', 1100),
            ('SIN018', 'UV789WX', 2300),
            ('SIN020', 'QR345ST', 1750);


--Query

-- 1) Targa e Marca delle Auto di cilindrata superiore a 2000 cc o di potenza superiore a 120 CV
SELECT Targa, Marca
FROM Auto
WHERE Cilindrata > 2000 OR Potenza > 120;

-- 2) Nome del proprietario e Targa delle Auto di cilindrata superiore a 2000 cc oppure di potenza superiore a 120 CV
SELECT Nome, Targa
FROM Auto 
JOIN Proprietari ON auto.CodF = Proprietari.CodF
WHERE Auto.Cilindrata > 2000 OR Auto.potenza > 120;

-- 3) Targa e Nome del proprietario delle Auto di cilindrata superiore a 2000 cc oppure di potenza superiore a 120 CV, assicurate presso la “SARA”
SELECT Nome, Targa
FROM Auto 
JOIN Proprietari ON auto.CodF = Proprietari.CodF
JOIN Assicurazioni ON auto.CodAss = Assicurazioni.CodAss
WHERE (Auto.Cilindrata > 2000 OR Auto.potenza > 120) AND Assicurazioni.Nome = 'SARA';

-- 4) Targa e Nome del proprietario delle Auto assicurate presso la “SARA” e coinvolte in sinistri il 20/01/02
SELECT Targa, Nome
FROM Auto
JOIN Proprietari ON Auto.CodF = Proprietari.CodF
JOIN Assicurazioni  ON auto.CodAss = Assicurazioni.CodAss
JOIN AutoCoinvolte ON Auto.targa = AutoCoinvolte.targa
JOIN Sinistro ON AutoCoinvolte.CodS = Sinistro.CodS
WHERE Assicurazioni.nome ='SARA'
WHERE Sinsitro.Data = '20-01-02';

-- 5) Per ciascuna Assicurazione, il nome, la sede ed il numero di auto assicurate
SELECT Nome, Sede
FROM Assicurazioni
JOIN Auto ON ass

-- 6) Per ciascuna auto “Fiat”, la targa dell’auto ed il numero di sinistri in cui è stata coinvolta


-- 7) Per ciascuna auto coinvolta in più di un sinistro, la targa dell’auto, il nome dell’Assicurazione ed il totale dei danni riportati


-- 8) CodF e Nome di coloro che possiedono più di un’auto


-- 9) La targa delle auto che non sono state coinvolte in sinistri dopo il 20/01/01


-- 10) Il codice dei sinistri in cui non sono state coinvolte auto con cilindrata inferiore a 2000 cc