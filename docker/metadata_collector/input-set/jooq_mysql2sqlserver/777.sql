create table t1 (i int) engine INNODB;
insert into t1 values (1);
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from t1;
create table t2 (i int) engine MYISAM;
