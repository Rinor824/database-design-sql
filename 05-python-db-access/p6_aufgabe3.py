from sqlalchemy import create_engine, URL, String, Date, ForeignKey, Table, Column
from sqlalchemy.orm import DeclarativeBase, mapped_column, Mapped, relationship, Session
import datetime

url = URL.create(
    "postgresql+psycopg2",
    host="postgres.fbi.h-da.de",
    port=5432,
    database="database",  # <-- anpassen
    username="username",  # <-- anpassen
    password="passwort",    # <-- anpassen
)

engine = create_engine(url, echo=False)

class Base(DeclarativeBase):
    pass

belongs_to = Table(
    "belongs_to",
    Base.metadata,
    Column("movie_id", ForeignKey("movie.imdbid"), primary_key=True),
    Column("genre_id", ForeignKey("genre.genre"), primary_key=True)
)

class Studio(Base):
    __tablename__ = "studio"

    name: Mapped[str] = mapped_column(String(255), primary_key=True)
    country: Mapped[str] = mapped_column(String(255))

    movies: Mapped[list["Movie"]] = relationship("Movie", back_populates="studio")

    def __init__(self, name, country):
        self.name = name
        self.country = country


class Movie(Base):
    __tablename__ = "movie"

    imdbid: Mapped[str] = mapped_column(String(255), primary_key=True)
    title: Mapped[str] = mapped_column(String(255))
    year: Mapped[datetime.date] = mapped_column(Date)

    studio_name: Mapped[str] = mapped_column(ForeignKey("studio.name"), nullable=False)

    studio: Mapped["Studio"] = relationship("Studio", back_populates="movies")
    genres: Mapped[list["Genre"]] = relationship("Genre", secondary=belongs_to, back_populates="movies")

    def __init__(self, imdbid, title, year):
        self.imdbid = imdbid
        self.title = title
        self.year = year


class Genre(Base):
    __tablename__ = "genre"

    genre: Mapped[str] = mapped_column(String(255), primary_key=True)

    movies: Mapped[list["Movie"]] = relationship("Movie", secondary=belongs_to, back_populates="genres")

    def __init__(self, genre):
        self.genre = genre

if __name__ == "__main__":
    Base.metadata.drop_all(engine)
    Base.metadata.create_all(engine)

    with Session(engine) as session:
        paramount = Studio("Paramount Pictures", "United States of America")
        warner = Studio("Warner Bros. Pictures", "United States of America")

        action = Genre("Action")
        thriller = Genre("Thriller")
        scifi = Genre("Science Fiction")
        romance = Genre("Romance")
        historical = Genre("Historical")

        titanic = Movie("tt0120338", "Titanic", "1997-12-19")
        titanic.genres.append(romance)
        historical.movies.append(titanic)

        stid = Movie("tt1408101", "Star Trek Into Darkness", "2013-05-17")
        stid.genres.append(scifi)
        stid.genres.append(action)

        stby = Movie("tt2660888", "Star Trek Beyond", "2016-06-22")
        stby.genres.append(scifi)

        ai = Movie("tt0212720", "A.I. Artificial Intelligence", "2001-06-29")
        ai.genres.append(scifi)

        tgm = Movie("tt0120689", "The Green Mile", "1999-12-10")
        tgm.genres.append(thriller)

        paramount.movies.append(stid)
        paramount.movies.append(stby)
        paramount.movies.append(titanic)

        ai.studio = warner
        tgm.studio = warner

        session.add(paramount)
        session.add(warner)
        session.commit()
        
        print("Erfolg! Alle Tabellen wurden erstellt und die Daten eingefügt.")