create table t1 (f1 int identity(1, 1) not null, f2 int, primary key (f1)) engine InnoDB;
select case when min(f1) >= 1000 then 1 when not (min(f1) >= 1000) then 0 end, case when count(*) = 20 then 1 when not (count(*) = 20) then 0 end, case when count(distinct f1) = 20 then 1 when not (count(distinct f1) = 20) then 0 end from t1 where f1 >= 1000;
select case when min(f1) >= 1000 then 1 when not (min(f1) >= 1000) then 0 end, case when count(*) = 40 then 1 when not (count(*) = 40) then 0 end, case when count(distinct f1) = 40 then 1 when not (count(distinct f1) = 40) then 0 end from t1 where f1 >= 1000;
drop table t1;
