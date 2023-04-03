create table t1 (a int) engine innodb;
insert into t1 values (1), (2), (3), (4);
delete from t1 where a = 1;
select user, state from information_schema.processlist order by 2;
select user, state from information_schema.processlist order by 2;
select user, state from information_schema.processlist order by 2;
delete from t1 where a = 3;
drop table t1;
