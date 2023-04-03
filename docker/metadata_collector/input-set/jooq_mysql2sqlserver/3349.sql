create global temporary table t1 (c1 int) engine INNODB;
insert into t1 values (1), (2), (3), (4), (5);
select case when count(*) = 5 then 1 when not (count(*) = 5) then 0 end from t1;
