create table collate3t1 (a TEXT, b TEXT);
insert into collate3t1 values ('2', null);
insert into collate3t1 values ('101', null);
insert into collate3t1 values ('12', null);
create view collate3v1 as select * from collate3t1 order by ((1) collate user_defined);
