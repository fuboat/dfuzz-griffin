create table t1 (a TEXT, b TEXT, c TEXT);
create table t2 (d TEXT, e TEXT);
create index t1bc on t1(c, b);
insert into t2 (e) values (1);
insert into t1 values (null, null, null);
select * from t2 left outer join t1 on (c = d and b in (10, 10, 10));
