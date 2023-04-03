create database d2;
create table d2.t1 (f1 int not null, primary key (f1)) engine InnoDB;
begin transaction;
begin transaction;
insert into d2.t1 values (1);
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from d2.t1;
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from d2.t1;
drop table d2.t1;
drop database d2;
