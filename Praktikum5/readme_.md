# Aufgabenbeschreibung zu den SQL-SELECTs

Diese readme.md dient als **Template** fuer Ihre SQL-SELECT Statements fuer Praktikum 5.

Nachdem Sie die zusaetzlichen Daten (siehe Aufgabenbeschreibung Praktikum 5) in Ihre Datenbank geladen haben und Ihre SQL-SELECT Statements das erwartete Ergebnis (siehe bereitgestellte Loesungen in Moodle) liefern, fuegen Sie diese SQL Statements hier in die entsprechenden Felder unter [SQL-SELECT Statements](#sql-select-statements) ein. Diese Statements werden geprueft und Gegenstand des Praktikums sein.

Die Musterloesungen zu den einzelnen SQL-Statements werden Ihnen ausgehaendigt, sodass Sie vor der Einreichung selbst kontrollieren koennen, ob Ihr Ergebnis korrekt ist.

<br>

# Zu beachtende Regeln!
Beachten Sie bei der Bearbeitung dieser Aufgabe folgendes:

### Regel Nr. 1
Formatieren sie die SQL-SELECT Statements so, dass es einfach ist diese zu lesen. Das bedeutet, schreiben Sie die SELECT-Statements **NICHT** in eine einzige Zeile.

Schreiben Sie die Statements stattdessen mit den einzelnen SQL Key-Fragmenten (SELECT, FROM, WHERE, etc.) pro Zeile und mit den noetigen Indents (Einrueckungen) auf.

<br>

### Regel Nr. 2 (WICHTIG!!!)
Machen Sie sich klar, dass Ihr SQL-Statement nicht dadurch automatisch korrekt ist, dass es die gleichen Ausgaben liefert, wie sie in der Loesung stehen! Ihr Statement sollte die gestellte Frage beantworten, und nicht rein zufaellig die gleiche Ausgabe liefern.

<br>

Und nun viel Spass bei der Generierung der SQL-Statements :-)

<br>

# SQL-SELECT Statements

1. Welche Fluege gehen am 01.10.2025?
```sql
SELECT a.flugnummer,
       a.datum,
       a.luftfahzeugzeichen
    FROM abflug a
    WHERE a.datum >= TIMESTAMP '2025-10-01 00:00:00'
      AND a.datum <  TIMESTAMP '2025-10-02 00:00:00'
    ORDER BY a.flugnummer;
```

2. Geben Sie Name, Vorname und Flugnummer aller Passagiere aus, die ueberhaupt Fluege gebucht haben.
```sql
SELECT p.nachname,
       p.vorname,
       b.flugnummer
    FROM passagier p
    JOIN buchung b
      ON p.kundennummer = b.kundennummer
    ORDER BY p.nachname, p.vorname;
```

3. Geben Sie die Namen (und **nur** die Namen) der Flughaefen aus, die von Heathrow Airport (LHR) aus angeflogen werden.
```sql
SELECT DISTINCT h.name
    FROM flug f
    JOIN flughafen h
      ON h.iatacode = f.ziel
    WHERE f.start = 'LHR'
    ORDER BY h.name;
```

4. Geben Sie die Gesamtsumme aus, die der Passagier "Michael Roth" fuer Tickets ausgegeben hat.
```sql
SELECT SUM(b.preis)
    FROM passagier p
    JOIN buchung b
      ON p.kundennummer = b.kundennummer
    WHERE p.vorname = 'Michael'
      AND p.nachname = 'Roth';
```

5. Geben Sie eine nach Anzahl der gebuchten Tickets sortierte Liste mit Namen und Vornamen der Passagiere sowie der Ticketanzahl aus.
```sql
SELECT p.nachname,
       p.vorname,
       COUNT(*) AS anzahl
    FROM passagier p
    JOIN buchung b
      ON b.kundennummer = p.kundennummer
    GROUP BY p.nachname, p.vorname
    ORDER BY anzahl DESC, p.nachname, p.vorname;
```

6. Schreiben Sie eine Abfrage, welche Flughaefen anzeigt, die **gar nicht** angeflogen werden.
```sql
SELECT h.iatacode
    FROM flughafen h
    WHERE NOT EXISTS (
        SELECT 1
            FROM flug f
            WHERE f.ziel = h.iatacode
    )
    ORDER BY h.iatacode;
```

7. Welche Flughaefen sind von Frankfurt aus nicht mit einem Direktflug, sondern lediglich mit einem Umstieg zu erreichen?
```sql
SELECT DISTINCT f2.ziel
    FROM flug f1
    JOIN flug f2
      ON f1.ziel = f2.start
    WHERE f1.start = 'FRA'
      AND f2.ziel <> 'FRA'
      AND NOT EXISTS (
          SELECT 1
              FROM flug f3
              WHERE f3.start = 'FRA'
                AND f3.ziel = f2.ziel
      )
    ORDER BY f2.ziel;
```

8. Wie viele Passagiere koennten theoretisch am 02.10.2025 von Frankfurt aus transportiert werden?
```sql
SELECT SUM(z.anzahlsitzplaetze) AS summe_passagiere
    FROM abflug a
    JOIN flug f
      ON f.flugnummer = a.flugnummer
    JOIN flugzeug z
      ON z.luftfahzeugzeichen = a.luftfahzeugzeichen
    WHERE f.start = 'FRA'
      AND a.datum >= TIMESTAMP '2025-10-02 00:00:00'
      AND a.datum <  TIMESTAMP '2025-10-03 00:00:00';
```

9. Mit welchem Flugzeugtyp werden die meisten Passagiere (bei voller Sitzplatzbelegung) bezogen auf die Abfluege transportiert?
```sql
SELECT z.typ,
       SUM(z.anzahlsitzplaetze) AS gesamt
    FROM abflug a
    JOIN flugzeug z
      ON z.luftfahzeugzeichen = a.luftfahzeugzeichen
    GROUP BY z.typ
    ORDER BY gesamt DESC;
```

10. Welche Flughaefen sind am haeufigsten Ziel von Flugverbindungen?
```sql
SELECT f.ziel,
       COUNT(*) AS anzahl
FROM flug f
GROUP BY f.ziel
HAVING COUNT(*) = (
    SELECT MAX(cnt)
    FROM (
        SELECT COUNT(*) AS cnt
        FROM flug
        GROUP BY ziel
    ) x
);

```

11. Geben Sie die Vor- und Nachnamen der Wartungstechniker aus, die das Flugzeug 'D-ABBB' gewartet haben.
```sql
SELECT DISTINCT
       t.techniker_vorname,
       t.techniker_nachname
    FROM wartung w
    JOIN wartungstechniker t
      ON t.techniker_nummer = w.techniker_nummer
    WHERE w.luftfahzeugzeichen = 'D-ABBB'
    ORDER BY t.techniker_nachname, t.techniker_vorname;
```

12. Geben Sie die Vor- und Nachnamen sowie die Anzahl der gewarteten Flugzeuge des Wartungstechnikers aus, der die meisten Flugzeuge gewartet hat.
```sql
SELECT t.techniker_vorname,
       t.techniker_nachname,
       COUNT(*) AS anzahl
FROM wartung w
JOIN wartungstechniker t
    ON t.techniker_nummer = w.techniker_nummer
GROUP BY t.techniker_vorname, t.techniker_nachname
HAVING COUNT(*) = (
    SELECT MAX(cnt)
    FROM (
        SELECT COUNT(*) AS cnt
        FROM wartung
        GROUP BY techniker_nummer
    ) x
);

```
