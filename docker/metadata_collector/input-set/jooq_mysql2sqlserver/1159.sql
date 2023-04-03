create table t1 (f1 int identity(1, 1) not null, f2 varchar(512), primary key (f1)) engine InnoDB;
begin transaction;
select case when count(*) = 10000 then 1 when not (count(*) = 10000) then 0 end from t1;
select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from t1;
select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from t1;
drop table t1;
