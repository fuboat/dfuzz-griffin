create table t2 (f1 char(5)) engine InnoDB;
create table t3 (f1 char(5)) engine InnoDB;
create table t4 (f1 char(5)) engine InnoDB;
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from t2;
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from t3;
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from t4;
drop table t2;
drop table t3;
drop table t4;
