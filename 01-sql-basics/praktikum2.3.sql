/*==============================================================*/
/* DBMS name:      PostgreSQL 14.x                              */
/* Created on:     07.05.2026 18:02:25                          */
/*==============================================================*/


drop table if exists Abflug;

drop table if exists Flug;

drop table if exists Flughafen;

drop table if exists Flugzeug;

/*==============================================================*/
/* Table: Abflug                                                */
/*==============================================================*/
create table Abflug (
   flugnummer           varchar(254)         not null,
   datum                timestamp            not null,
   luftfahrzeugkennzeichen varchar(254)         not null,
   constraint PK_ABFLUG primary key (flugnummer, datum, luftfahrzeugkennzeichen)
);

/*==============================================================*/
/* Table: Flug                                                  */
/*==============================================================*/
create table Flug (
   flugnummer           varchar(254)         not null,
   iataCode             varchar(254)         not null,
   Flu_iataCode         varchar(254)         not null,
   constraint PK_FLUG primary key (flugnummer)
);

/*==============================================================*/
/* Table: Flughafen                                             */
/*==============================================================*/
create table Flughafen (
   iataCode             varchar(254)         not null,
   name                 varchar(254),
   laengengrad          numeric,
   breitengrad          numeric,
   constraint PK_FLUGHAFEN primary key (iataCode)
);

/*==============================================================*/
/* Table: Flugzeug                                              */
/*==============================================================*/
create table Flugzeug (
   luftfahrzeugkennzeichen varchar(254)         not null,
   typ                  varchar(254),
   sitzplaetze          integer,
   constraint PK_FLUGZEUG primary key (luftfahrzeugkennzeichen)
);

alter table Abflug
   add constraint FK_ABFLUG_FK_ABFLUG_FLUG foreign key (flugnummer)
      references Flug (flugnummer)
      on delete restrict on update restrict;

alter table Abflug
   add constraint FK_ABFLUG_FK_FLUGZE_FLUGZEUG foreign key (luftfahrzeugkennzeichen)
      references Flugzeug (luftfahrzeugkennzeichen)
      on delete restrict on update restrict;

alter table Flug
   add constraint FK_FLUG_ASSOCIATI_FLUGHAFE foreign key (iataCode)
      references Flughafen (iataCode)
      on delete restrict on update restrict;

alter table Flug
   add constraint FK_FLUG_FK_FLUG_F_FLUGHAFE foreign key (Flu_iataCode)
      references Flughafen (iataCode)
      on delete restrict on update restrict;

