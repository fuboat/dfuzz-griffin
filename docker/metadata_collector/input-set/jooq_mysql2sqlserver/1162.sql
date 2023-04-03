create table t1 (f1 int identity(1, 1) not null, f2 char(255), primary key (f1)) engine InnoDB;
begin transaction;
commit;
select case when count(*) = 1000 then 1 when not (count(*) = 1000) then 0 end from t1;
select case when count(*) = 1000 then 1 when not (count(*) = 1000) then 0 end from t1 where f2 = replicate('z', 255);
drop table t1;
