CREATE VIEW view_alle_daten AS
SELECT
    l.matrikelnummer,
    s.name,
    s.nachname,
    s.geburtsdatum,
    l.belegnummer,
    l.versuch,
    l.note,
    v.belegnummer AS veranstaltung_belegnummer,
    v.bezeichnung AS studiengang_bezeichnung,
    sg.sg_name
FROM Pruefung      AS l
JOIN Student       AS s  ON l.matrikelnummer = s.matrikelnummer
JOIN Modul AS v  ON l.belegnummer = v.belegnummer
JOIN Studiengang   AS sg ON v.bezeichnung = sg.bezeichnung;
