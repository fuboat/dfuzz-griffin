create table PHOTO (PERSON_ID varchar(50) not null, DOB varchar(50) not null, PHOTO_DETAILS varchar(50) null, constraint PK_PHOTO primary key (PERSON_ID, DOB), constraint FK_PHOTO_2_PERSON foreign key (PERSON_ID, DOB) references PERSON (PERSON_ID, DOB)) engine InnoDB;
create table ADDRESS (PERSON_ID varchar(50) not null, DOB varchar(50) not null, ADDRESS_ID varchar(50) not null, ADDRESS_DETAILS nvarchar(250) null, constraint PK_ADDRESS primary key (PERSON_ID, DOB, ADDRESS_ID), constraint FK_ADDRESS_2_PERSON foreign key (PERSON_ID, DOB) references PERSON (PERSON_ID, DOB) on delete cascade) engine InnoDB;
insert into PERSON values ([10], [11011999], [John]);
insert into PHOTO values ([10], [11011999], [new photo]);
drop table PHOTO;
drop table ADDRESS;
drop table PERSON;
