create database test_8428;
use test_8428;
create table t1 (i int) engine INNODB;
insert into t1 values (1), (2), (3), (4), (5);
select * into t2 from t1;
select * from test_8428.t1;
drop database test_8428;
