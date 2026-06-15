INSERT INTO Studiengang (bezeichnung, sg_name)
SELECT DISTINCT bezeichnung, sg_name
FROM vorgabe;

INSERT INTO Student (matrikelnummer, name, nachname, geburtsdatum)
SELECT DISTINCT matrikelnummer, name, nachname, geburtsdatum
FROM vorgabe;

INSERT INTO Modul (belegnummer, bezeichnung)
SELECT DISTINCT belegnummer, bezeichnung
FROM vorgabe;

INSERT INTO Pruefung (versuch, belegnummer, matrikelnummer, note)
SELECT DISTINCT versuch, belegnummer, matrikelnummer, note
FROM vorgabe;