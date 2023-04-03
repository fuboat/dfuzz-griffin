create table MAIN (Id int, Id1 int);
create table B (Id int, Id1 int);
create view v1 as select * from B;
create view v2 as select * from MAIN;
insert into MAIN (Id, Id1) values (2, 3);
insert into B (Id, Id1) values (2, 3);
insert into B select * from (select * from B) x union all select * from (select * from MAIN where exists (select * from B where B.Id = MAIN.Id)) x;
select * from B;
