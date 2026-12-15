/*==============================================================*/
/* DBMS name:      PostgreSQL 14.x                              */
/* Created on:     11.05.2026 15:05:39                          */
/*==============================================================*/


drop index if exists ASSOCIATION_4_FK;

drop index if exists ASSOCIATION_1_FK;

drop index if exists ABFLUG_PK;

drop table if exists Abflug;

drop index if exists ASSOCIATION_3_FK;

drop index if exists ASSOCIATION_2_FK;

drop index if exists FLUG_PK;

drop table if exists Flug;

drop index if exists FLUGHAFEN_PK;

drop table if exists Flughafen;

drop index if exists FLUGZEUG_PK;

drop table if exists Flugzeug;

/*==============================================================*/
/* Table: Abflug                                                */
/*==============================================================*/
create table Abflug (
   flugnummer           varchar(254)         not null,
   datum                date                 not null,
   luftfahzeugzeichen   varchar(254)         not null,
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
luftfahzeugzeichen
);

/*==============================================================*/
/* Table: Flug                                                  */
/*==============================================================*/
create table Flug (
   flugnummer           varchar(254)         not null,
   lateCode             varchar(254)         not null,
   Flu_lateCode         varchar(254)         not null,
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
lateCode
);

/*==============================================================*/
/* Index: ASSOCIATION_3_FK                                      */
/*==============================================================*/
create  index ASSOCIATION_3_FK on Flug (
Flu_lateCode
);

/*==============================================================*/
/* Table: Flughafen                                             */
/*==============================================================*/
create table Flughafen (
   lateCode             varchar(254)         not null,
   name                 varchar(254),
   laengengrad          numeric,
   breitengrad          numeric,
   constraint PK_FLUGHAFEN primary key (lateCode)
);

/*==============================================================*/
/* Index: FLUGHAFEN_PK                                          */
/*==============================================================*/
create unique index FLUGHAFEN_PK on Flughafen (
lateCode
);

/*==============================================================*/
/* Table: Flugzeug                                              */
/*==============================================================*/
create table Flugzeug (
   luftfahzeugzeichen   varchar(254)         not null,
   typ                  varchar(254),
   anzahlSitzPlaetze    integer,
   constraint PK_FLUGZEUG primary key (luftfahzeugzeichen)
);

/*==============================================================*/
/* Index: FLUGZEUG_PK                                           */
/*==============================================================*/
create unique index FLUGZEUG_PK on Flugzeug (
luftfahzeugzeichen
);

alter table Abflug
   add constraint FK_ABFLUG_ASSOCIATI_FLUG foreign key (flugnummer)
      references Flug (flugnummer)
      on delete restrict on update restrict;

alter table Abflug
   add constraint FK_ABFLUG_ASSOCIATI_FLUGZEUG foreign key (luftfahzeugzeichen)
      references Flugzeug (luftfahzeugzeichen)
      on delete restrict on update restrict;

alter table Flug
   add constraint FK_FLUG_START_FLU_FLUGHAFE foreign key (lateCode)
      references Flughafen (lateCode)
      on delete restrict on update restrict;

alter table Flug
   add constraint FK_FLUG_ZIEL_FLUG_FLUGHAFE foreign key (Flu_lateCode)
      references Flughafen (lateCode)
      on delete restrict on update restrict;

