create table t1 (a TEXT, b TEXT, c TEXT);
create table t2 (a TEXT, b TEXT, c TEXT);
insert into t2 select * from t2;
