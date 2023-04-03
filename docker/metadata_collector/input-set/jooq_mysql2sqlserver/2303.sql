create table t1 (i int, j int);
create view v1 as select i from t1;
drop table t1;
