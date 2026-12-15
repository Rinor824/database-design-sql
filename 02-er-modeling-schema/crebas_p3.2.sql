/*==============================================================*/
/* DBMS name:      PostgreSQL 14.x                              */
/* Created on:     18.05.2026 16:34:39                          */
/*==============================================================*/


drop index if exists ASSOCIATION_4_FK;

drop index if exists ASSOCIATION_1_FK;

drop index if exists ABFLUG_PK;

drop table if exists Abflug cascade;

drop index if exists ASSOCIATION_3_FK;

drop index if exists ASSOCIATION_2_FK;

drop index if exists FLUG_PK;

drop table if exists Flug cascade;

drop index if exists FLUGHAFEN_PK;

drop table if exists Flughafen cascade;

drop index if exists FLUGZEUG_PK;

drop table if exists Flugzeug cascade;

drop index if exists ASSOCIATION_8_FK;

drop index if exists ASSOCIATION_7_FK;

drop index if exists BUCHUNG_PK;

drop table if exists buchung cascade;

drop index if exists PASSAGIER_PK;

drop table if exists passagier cascade;

drop index if exists ASSOCIATION_6_FK;

drop index if exists ASSOCIATION_5_FK;

drop index if exists WARTUNG_PK;

drop table if exists wartung cascade;

drop index if exists WARTUNGSTECHNIKER_PK;

drop table if exists wartungstechniker cascade;

/*==============================================================*/
/* Table: Abflug                                                */
/*==============================================================*/
create table Abflug (
   flugnummer           varchar(254)         not null,
   datum                date                 not null,
   luftfahrzeugzeichen  varchar(254)         not null,
   constraint PK_ABFLUG primary key (flugnummer, datum)
);

/*==============================================================*/
/* Index: ABFLUG_PK                                             */
/*==============================================================*/
create unique index ABFLUG_PK on Abflug (
flugnummer,
datum
);

/*==============================================================*/
/* Index: ASSOCIATION_1_FK                                      */
/*==============================================================*/
create  index ASSOCIATION_1_FK on Abflug (
flugnummer
);

/*==============================================================*/
/* Index: ASSOCIATION_4_FK                                      */
/*==============================================================*/
create  index ASSOCIATION_4_FK on Abflug (
luftfahrzeugzeichen
);

/*==============================================================*/
/* Table: Flug                                                  */
/*==============================================================*/
create table Flug (
   flugnummer           varchar(254)         not null,
   IataCode             varchar(254)         not null,
   Flu_IataCode         varchar(254)         not null,
   constraint PK_FLUG primary key (flugnummer)
);

/*==============================================================*/
/* Index: FLUG_PK                                               */
/*==============================================================*/
create unique index FLUG_PK on Flug (
flugnummer
);

/*==============================================================*/
/* Index: ASSOCIATION_2_FK                                      */
/*==============================================================*/
create  index ASSOCIATION_2_FK on Flug (
IataCode
);

/*==============================================================*/
/* Index: ASSOCIATION_3_FK                                      */
/*==============================================================*/
create  index ASSOCIATION_3_FK on Flug (
Flu_IataCode
);

/*==============================================================*/
/* Table: Flughafen                                             */
/*==============================================================*/
create table Flughafen (
   IataCode             varchar(254)         not null,
   name                 varchar(254),
   laengengrad          numeric,
   breitengrad          numeric,
   constraint PK_FLUGHAFEN primary key (IataCode)
);

/*==============================================================*/
/* Index: FLUGHAFEN_PK                                          */
/*==============================================================*/
create unique index FLUGHAFEN_PK on Flughafen (
IataCode
);

/*==============================================================*/
/* Table: Flugzeug                                              */
/*==============================================================*/
create table Flugzeug (
   luftfahrzeugzeichen  varchar(254)         not null,
   typ                  varchar(254),
   anzahlSitzPlaetze    integer,
   constraint PK_FLUGZEUG primary key (luftfahrzeugzeichen)
);

/*==============================================================*/
/* Index: FLUGZEUG_PK                                           */
/*==============================================================*/
create unique index FLUGZEUG_PK on Flugzeug (
luftfahrzeugzeichen
);

/*==============================================================*/
/* Table: buchung                                               */
/*==============================================================*/
create table buchung (
   flugnummer           varchar(254)         not null,
   datum                date                 not null,
   kundennummer         integer              not null,
   preis                real,
   constraint PK_BUCHUNG primary key (flugnummer, datum, kundennummer)
);

/*==============================================================*/
/* Index: BUCHUNG_PK                                            */
/*==============================================================*/
create unique index BUCHUNG_PK on buchung (
flugnummer,
datum,
kundennummer
);

/*==============================================================*/
/* Index: ASSOCIATION_7_FK                                      */
/*==============================================================*/
create  index ASSOCIATION_7_FK on buchung (
flugnummer,
datum
);

/*==============================================================*/
/* Index: ASSOCIATION_8_FK                                      */
/*==============================================================*/
create  index ASSOCIATION_8_FK on buchung (
kundennummer
);

/*==============================================================*/
/* Table: passagier                                             */
/*==============================================================*/
create table passagier (
   kundennummer         integer              not null,
   vorname              varchar(254),
   nachname             varchar(254),
   bonusmeilenkonto     integer				 Default 0,
   constraint PK_PASSAGIER primary key (kundennummer)
);

/*==============================================================*/
/* Index: PASSAGIER_PK                                          */
/*==============================================================*/
create unique index PASSAGIER_PK on passagier (
kundennummer
);

/*==============================================================*/
/* Table: wartung                                               */
/*==============================================================*/
create table wartung (
   luftfahrzeugzeichen  varchar(254)         not null,
   techniker_nummer     integer              not null,
   datum                Date                 not null,
   constraint PK_WARTUNG primary key (luftfahrzeugzeichen, techniker_nummer, datum)
);

/*==============================================================*/
/* Index: WARTUNG_PK                                            */
/*==============================================================*/
create unique index WARTUNG_PK on wartung (
luftfahrzeugzeichen,
techniker_nummer,
datum
);

/*==============================================================*/
/* Index: ASSOCIATION_5_FK                                      */
/*==============================================================*/
create  index ASSOCIATION_5_FK on wartung (
luftfahrzeugzeichen
);

/*==============================================================*/
/* Index: ASSOCIATION_6_FK                                      */
/*==============================================================*/
create  index ASSOCIATION_6_FK on wartung (
techniker_nummer
);

/*==============================================================*/
/* Table: wartungstechniker                                     */
/*==============================================================*/
create table wartungstechniker (
   techniker_nummer     integer              not null,
   techniker_vorname    varchar(254),
   techniker_nachname   varchar(254),
   constraint PK_WARTUNGSTECHNIKER primary key (techniker_nummer)
);

/*==============================================================*/
/* Index: WARTUNGSTECHNIKER_PK                                  */
/*==============================================================*/
create unique index WARTUNGSTECHNIKER_PK on wartungstechniker (
techniker_nummer
);

alter table Abflug
   add constraint FK_ABFLUG_ASSOCIATI_FLUG foreign key (flugnummer)
      references Flug (flugnummer)
      on delete restrict on update restrict;

alter table Abflug
   add constraint FK_ABFLUG_ASSOCIATI_FLUGZEUG foreign key (luftfahrzeugzeichen)
      references Flugzeug (luftfahrzeugzeichen)
      on delete restrict on update restrict;

alter table Flug
   add constraint FK_FLUG_START_FLUGHAFE foreign key (IataCode)
      references Flughafen (IataCode)
      on delete restrict on update restrict;

alter table Flug
   add constraint FK_FLUG_ZIEL_FLUGHAFE foreign key (Flu_IataCode)
      references Flughafen (IataCode)
      on delete restrict on update restrict;

alter table buchung
   add constraint FK_BUCHUNG_ASSOCIATI_ABFLUG foreign key (flugnummer, datum)
      references Abflug (flugnummer, datum)
      on delete restrict on update restrict;

alter table buchung
   add constraint FK_BUCHUNG_ASSOCIATI_PASSAGIE foreign key (kundennummer)
      references passagier (kundennummer)
      on delete restrict on update restrict;

alter table wartung
   add constraint FK_WARTUNG_ASSOCIATI_FLUGZEUG foreign key (luftfahrzeugzeichen)
      references Flugzeug (luftfahrzeugzeichen)
      on delete restrict on update restrict;

alter table wartung
   add constraint FK_WARTUNG_ASSOCIATI_WARTUNGS foreign key (techniker_nummer)
      references wartungstechniker (techniker_nummer)
      on delete restrict on update restrict;

