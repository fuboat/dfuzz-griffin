create table t1 (a TEXT, b TEXT);
create table t2 (c TEXT, d TEXT);
select j1.b from (select * from t1 join t2 on a = c) j1;
select j1.b from (select * from t1 join t2 on a = c) j1;
