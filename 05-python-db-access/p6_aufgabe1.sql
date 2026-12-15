CREATE OR REPLACE FUNCTION getFreeSeats(p_flugnummer VARCHAR, p_datum DATE) 
RETURNS INTEGER AS $$
DECLARE
    v_kapazitaet INTEGER;
    v_gebucht INTEGER;
BEGIN
    SELECT z.anzahlSitzPlaetze INTO v_kapazitaet
    FROM abflug a
    JOIN flugzeug z ON a.luftfahrzeugzeichen = z.luftfahrzeugzeichen
    WHERE a.flugnummer = p_flugnummer 
      AND a.datum = p_datum;

    IF v_kapazitaet IS NULL THEN
        RETURN 0;
    END IF;

    SELECT COUNT(*) INTO v_gebucht
    FROM buchung
    WHERE flugnummer = p_flugnummer 
      AND datum = p_datum;

    RETURN v_kapazitaet - v_gebucht;
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION check_free_seats_func()
RETURNS TRIGGER AS $$
BEGIN
    IF getFreeSeats(NEW.flugnummer, NEW.datum) <= 0 THEN
        RAISE EXCEPTION 'Buchung fehlgeschlagen: Keine freien Plätze auf Flug % am %', NEW.flugnummer, NEW.datum;
    END IF;
    
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

DROP TRIGGER IF EXISTS trg_check_booking ON buchung;
CREATE TRIGGER trg_check_booking
BEFORE INSERT ON buchung
FOR EACH ROW
EXECUTE FUNCTION check_free_seats_func();