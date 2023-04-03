create table t1 (x TEXT, y TEXT, z TEXT);
create table t2 (a TEXT, b TEXT);
insert into t1 values (1000, 2000, 3000);
insert into t2 values (null, null);
select * from t2;
