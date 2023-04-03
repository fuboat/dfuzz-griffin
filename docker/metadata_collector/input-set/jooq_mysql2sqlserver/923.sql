create table t1 (f1 int) engine MyISAM;
insert into t1 values (1);
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from t1;
drop table t1;
