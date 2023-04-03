create table t2 (f1 int) engine InnoDB;
begin transaction;
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from INFORMATION_SCHEMA.PROCESSLIST where INFO = 'Commit';
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from t2;
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from t2;
drop table t2;
