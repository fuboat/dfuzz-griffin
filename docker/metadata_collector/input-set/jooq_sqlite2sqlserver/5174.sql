create table t1 (a TEXT, b TEXT);
create table t2 (a TEXT, b TEXT);
create table t3 (a TEXT, b TEXT);
commit;
insert into t3 select * from t3;
insert into t3 select * from t3;
insert into t3 select * from t3;
insert into t3 select * from t3;
insert into t3 select * from t3;
