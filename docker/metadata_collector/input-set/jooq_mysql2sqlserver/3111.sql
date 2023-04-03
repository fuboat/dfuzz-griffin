create table t2 (b int);
create table t3 (c int);
create view v2 as select * from t2;
create view v3 as select * from t3;
