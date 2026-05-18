DELETE FROM buchung;
DELETE FROM Abflug;
DELETE FROM Flug;
DELETE FROM wartung;
DELETE FROM Flugzeug;
DELETE FROM Flughafen;
DELETE FROM passagier;
DELETE FROM wartungstechniker;

INSERT INTO Flughafen (iataCode, name, laengengrad, breitengrad) VALUES 
('ATL', 'Hartsfield-Jackson International Airport Atlanta', -84.428056, 33.636667),
('PEK', 'Beijing Capital International Airport', 116.5975, 40.0725),
('DXB', 'Dubai International Airport', 55.364444, 25.252778),
('ORD', 'Chicago O Hare International Airport', -87.904722, 41.978611),
('HND', 'Tokyo International Airport', 139.781111, 35.553333),
('LHR', 'Heathrow Airport', -0.461389, 51.4775),
('LAX', 'Los Angeles International Airport', -118.408056, 33.9425),
('HKG', 'Hong Kong International Airport', 113.914444, 22.308889),
('CDG', 'Paris Charles de Gaulle Airport', 2.547778, 49.009722),
('DFW', 'Dallas International Airport', -97.038056, 32.896944),
('IST', 'Istanbul Atatürk Airport', 28.814167, 40.976111),
('FRA', 'Frankfurt Airport', 8.570556, 50.033333),
('WDH', 'Hosea Kutako International Airport', 17.47095, -22.479894);

INSERT INTO Flugzeug (luftfahrzeugzeichen, typ, anzahlSitzPlaetze) VALUES 
('D-ABBB', 'Airbus A330-300', 236),
('D-ABBC', 'Airbus A330-300', 240),
('D-ABBD', 'Airbus A330-300', 221),
('D-ABBE', 'Airbus A330-300', 231),
('D-ABBF', 'Airbus A340-300', 280),
('D-ABBG', 'Airbus A340-300', 271),
('D-ABBH', 'Airbus A340-300', 243),
('D-ABBI', 'Airbus A340-600', 266),
('D-ABBK', 'Airbus A340-600', 293),
('D-ABBL', 'Airbus A380-800', 509),
('D-ABBM', 'Airbus A350-900', 293),
('D-ABBO', 'Airbus A350-900', 297),
('D-ABBP', 'Airbus A350-900', 288),
('D-ABBQ', 'Airbus A350-900', 288),
('D-ABBR', 'Airbus A320-200', 168),
('D-ABBS', 'Airbus A320-200', 168),
('D-ABBT', 'Airbus A320-200', 170),
('D-ABBU', 'Airbus A320-200', 142),
('D-ABBW', 'Boeing B747-8', 364),
('D-ABBX', 'Boeing B747-8', 364),
('D-ABBY', 'Boeing B747-8', 364),
('D-ABBZ', 'Boeing B747-8', 364),
('D-ABCA', 'Boeing B737-700', 86),
('D-ABCC', 'Boeing B737-700', 88);

INSERT INTO Flug (flugnummer, iataCode, Flu_iataCode) VALUES 
('LH-100', 'ATL', 'FRA'),
('LH-102', 'DXB', 'FRA'),
('LH-103', 'ORD', 'FRA'),
('LH-104', 'HND', 'FRA'),
('LH-105', 'LHR', 'FRA'),
('LH-106', 'LAX', 'FRA'),
('LH-107', 'HKG', 'FRA'),
('LH-108', 'CDG', 'FRA'),
('LH-109', 'DFW', 'FRA'),
('LH-110', 'IST', 'FRA'),
('LH-200', 'ATL', 'LHR'),
('LH-201', 'PEK', 'LHR'),
('LH-202', 'DXB', 'LHR'),
('LH-203', 'ORD', 'LHR'),
('LH-204', 'FRA', 'LHR');

INSERT INTO Abflug (flugnummer, datum, luftfahrzeugzeichen) VALUES 
('LH-100', '2025-10-01', 'D-ABBL'),
('LH-100', '2025-10-02', 'D-ABBL'),
('LH-100', '2025-10-03', 'D-ABBL'),
('LH-100', '2025-10-04', 'D-ABBL'),
('LH-100', '2025-10-05', 'D-ABBL'),
('LH-100', '2025-10-06', 'D-ABBL'),
('LH-100', '2025-10-07', 'D-ABBK'),
('LH-100', '2025-10-08', 'D-ABBK'),
('LH-102', '2025-10-02', 'D-ABBB'),
('LH-102', '2025-10-04', 'D-ABBB'),
('LH-102', '2025-10-06', 'D-ABBB'),
('LH-103', '2025-10-09', 'D-ABBB'),
('LH-104', '2025-10-03', 'D-ABBB'),
('LH-104', '2025-10-05', 'D-ABBB'),
('LH-104', '2025-10-07', 'D-ABBB'),
('LH-104', '2025-10-09', 'D-ABBB'),
('LH-105', '2025-10-01', 'D-ABBB'),
('LH-105', '2025-10-02', 'D-ABBB'),
('LH-105', '2025-10-03', 'D-ABBB'),
('LH-200', '2025-10-01', 'D-ABCA'),
('LH-200', '2025-10-02', 'D-ABCA'),
('LH-201', '2025-10-03', 'D-ABCA'),
('LH-201', '2025-10-05', 'D-ABBR'),
('LH-202', '2025-10-05', 'D-ABCA'),
('LH-202', '2025-10-09', 'D-ABCA'),
('LH-203', '2025-10-04', 'D-ABCA'),
('LH-203', '2025-10-05', 'D-ABCA'),
('LH-203', '2025-10-06', 'D-ABCC'),
('LH-204', '2025-10-01', 'D-ABBF'),
('LH-204', '2025-10-03', 'D-ABBI'),
('LH-204', '2025-10-08', 'D-ABBM');

-- NEUE TABELLEN AUS P3

INSERT INTO passagier (kundennummer, nachname, vorname, bonusmeilenkonto) VALUES 
(1, 'Roth', 'Michael', 0),
(2, 'Schestag', 'Inge', 0),
(3, 'Störl', 'Uta', 0),
(4, 'Muth', 'Peter', 0),
(5, 'Peter', 'Thorsten', 0),
(6, 'Ruehl', 'Stefan', 0);

INSERT INTO buchung (kundennummer, flugnummer, datum, preis) VALUES 
(1, 'LH-100', '2025-10-01', 100.00),
(5, 'LH-102', '2025-10-04', 100.00),
(6, 'LH-104', '2025-10-07', 100.00);

INSERT INTO wartungstechniker (techniker_nummer, techniker_vorname, techniker_nachname) VALUES 
(1, 'Max', 'Stark'),
(2, 'Felix', 'Meier'),
(3, 'Lisa', 'Sturm'),
(4, 'Karsten', 'Fischer');

INSERT INTO wartung (techniker_nummer, luftfahrzeugzeichen, datum) VALUES 
(1, 'D-ABBB', '2019-10-01'),
(2, 'D-ABBB', '2018-10-02'),
(3, 'D-ABBB', '2020-10-01'),
(1, 'D-ABBC', '2018-09-01'),
(2, 'D-ABBC', '2018-12-02'),
(3, 'D-ABBC', '2017-10-01'),
(4, 'D-ABBC', '2016-10-01'),
(4, 'D-ABBD', '2017-12-01'),
(2, 'D-ABBE', '2021-10-01'),
(4, 'D-ABBE', '2022-10-01'),
(1, 'D-ABBF', '2015-10-01'),
(2, 'D-ABBF', '2018-10-02'),
(3, 'D-ABBF', '2018-10-03'),
(4, 'D-ABBF', '2018-10-04'),
(3, 'D-ABBG', '2018-10-05'),
(4, 'D-ABBG', '2018-10-06'),
(1, 'D-ABBH', '2018-10-07'),
(2, 'D-ABBH', '2018-10-08'),
(3, 'D-ABBH', '2018-10-09'),
(2, 'D-ABBI', '2018-10-10'),
(2, 'D-ABBK', '2018-10-11'),
(3, 'D-ABBK', '2018-10-12'),
(1, 'D-ABBL', '2010-10-01'),
(2, 'D-ABBL', '2011-10-01'),
(4, 'D-ABBL', '2012-10-01'),
(1, 'D-ABBM', '2013-10-01'),
(2, 'D-ABBM', '2014-10-01'),
(3, 'D-ABBM', '2015-10-01'),
(4, 'D-ABBM', '2016-10-01'),
(1, 'D-ABBO', '2017-10-01'),
(4, 'D-ABBO', '2018-10-01'),
(3, 'D-ABBP', '2019-10-01'),
(1, 'D-ABBQ', '2020-10-01'),
(2, 'D-ABBQ', '2021-10-01'),
(3, 'D-ABBQ', '2022-10-01'),
(4, 'D-ABBQ', '2022-10-01'),
(1, 'D-ABBR', '2022-10-01'),
(1, 'D-ABBR', '2022-10-02'),
(4, 'D-ABBS', '2022-10-03'),
(1, 'D-ABBS', '2022-10-04'),
(2, 'D-ABBT', '2022-10-05'),
(3, 'D-ABBU', '2022-10-06'),
(4, 'D-ABBW', '2022-10-07'),
(2, 'D-ABBX', '2022-10-08'),
(4, 'D-ABBY', '2022-10-09'),
(1, 'D-ABBZ', '2022-10-10'),
(3, 'D-ABCA', '2022-10-11'),
(2, 'D-ABCC', '2022-10-12');