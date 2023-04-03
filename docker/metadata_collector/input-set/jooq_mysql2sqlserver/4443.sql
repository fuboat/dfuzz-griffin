create table t1 (i int) engine INNODB;
insert into t1 values (1), (2);
select case when count(*) = 2 then 1 when not (count(*) = 2) then 0 end from t1;
delete from t1;
select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from t1;
drop table t1;
