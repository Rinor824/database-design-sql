from sqlalchemy import create_engine, URL, text

url = URL.create(
    "postgresql+psycopg2",
    host="postgres.fbi.h-da.de",
    port=5432,
    database="database", # <-- anpassen
    username="username", # <-- anpassen
    password="passwort" # <-- anpassen
)

engine = create_engine(url, echo=False)

def get_all_airports():
    airports = []
    with engine.connect() as con:
        s = text("SELECT iatacode, name FROM flughafen ORDER BY name")
        result = con.execute(s)
        for row in result:
            airports.append((row[0], row[1]))
    return airports

def login(vorname: str, nachname: str) -> int:
    with engine.connect() as con:
        s = text("SELECT kundennummer FROM passagier WHERE vorname = :v AND nachname = :n")
        result = con.execute(s, {"v": vorname, "n": nachname})
        row = result.fetchone()

        if row is not None:
            return row[0]

        s = text("SELECT MAX(kundennummer) FROM passagier")
        result = con.execute(s)
        max_id = result.fetchone()[0]

        if max_id is None:
            new_id = 1
        else:
            new_id = max_id + 1

        s = text("INSERT INTO passagier (kundennummer, vorname, nachname, bonusmeilen) VALUES (:id, :v, :n, 0)")
        con.execute(s, {"id": new_id, "v": vorname, "n": nachname})
        
        con.commit()
        return new_id

def book_flight(current_user: int, home: str):
    with engine.connect() as con:
        s = text("""
            SELECT a.flugnummer, a.datum, fh.name 
            FROM abflug a 
            JOIN flug f ON a.flugnummer = f.flugnummer 
            JOIN flughafen fh ON f.flu_iatacode = fh.iatacode 
            WHERE f.iatacode = :home
            ORDER BY a.datum
        """)
        result = con.execute(s, {"home": home})
        flights = result.fetchall()

        if len(flights) == 0:
            print("Keine Abflüge von diesem Flughafen gefunden.")
            return

        print("\nVerfügbare Flüge:")
        for i, row in enumerate(flights):
            print(f"{i}: Flug {row[0]} am {row[1]} nach {row[2]}")

        try:
            choice = int(input("\nWelchen Flug buchen? (Nummer tippen): "))
            if choice < 0 or choice >= len(flights):
                print("Ungültige Auswahl!")
                return
            
            flugnummer = flights[choice][0]
            datum = flights[choice][1]

            s = text("INSERT INTO buchung (kundennummer, flugnummer, datum, preis) VALUES (:k, :f, :d, 99)")
            con.execute(s, {"k": current_user, "f": flugnummer, "d": datum})
            
            con.commit() 
            print("Buchung erfolgreich für 99€ eingetragen!")

        except Exception as e:
            print(f"\nBuchung fehlgeschlagen: {e}")

if __name__ == "__main__":
    current_user = None
    home = None
    while True:
        print()
        if current_user is None:
            print("Buchungssystem für Flüge - Hauptmenü")
            print("------------------------------------")
        else:
            print(f"Buchungssystem für Flüge - Hauptmenü (Eingeloggt: {current_user})")
            print("----------------------------------------------------")

        print("1 Benutzer einloggen")
        if current_user is not None:
            print("2 Heimatflughafen wählen")
            print("3 Flüge anzeigen und buchen")
        print("0 Programm beenden")
        inp = input("Eingabe? ")

        if inp == "0":
            break

        if inp == "1":
            vorname = input("Vorname? ")
            nachname = input("Nachname? ")
            current_user = login(vorname, nachname)
            print("Passagier eingeloggt")

        if current_user is not None and inp == "2":
            print()
            airports = get_all_airports()
            for airport in enumerate(airports):
                print(f"{airport[0]} - {airport[1][0]} ({airport[1][1]})")
            
            try:
                inp = int(input("Welche Flughafennummer? "))
                if inp < 0 or inp >= len(airports):
                    print("Ungültige Nummer ausgewählt!")
                else:
                    home = airports[inp][0]
            except ValueError:
                print("Bitte eine Zahl eingeben!")

        if current_user is not None and inp == "3":
            if home is None:
                print("Bitte zuerst einen Heimatflughafen wählen")
            else:
                book_flight(current_user, home)