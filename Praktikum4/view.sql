CREATE VIEW view_alle_daten AS
SELECT
    p.matrikelnummer,
    s.name,
    s.nachname,
    s.geburtsdatum,
    p.belegnummer,
    p.versuch,
    p.note,
    m.belegnummer AS veranstaltung_belegnummer,
    m.bezeichnung AS studiengang_bezeichnung,
    sg.sg_name
FROM Pruefung      AS p
JOIN Student       AS s  ON p.matrikelnummer = s.matrikelnummer
JOIN Modul AS m  ON p.belegnummer = m.belegnummer
JOIN Studiengang   AS sg ON m.bezeichnung = sg.bezeichnung;
