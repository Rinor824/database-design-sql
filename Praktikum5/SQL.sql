ALTER TABLE buchung
    ADD CONSTRAINT preis_mindestens_50
    CHECK (preis >= 50);

ALTER TABLE flugzeug
    ADD CONSTRAINT keine_leeren_flugzeuge
    CHECK (anzahlsitzplaetze >= 0);

ALTER TABLE flugzeug
    ALTER COLUMN anzahlsitzplaetze SET DEFAULT 100;
