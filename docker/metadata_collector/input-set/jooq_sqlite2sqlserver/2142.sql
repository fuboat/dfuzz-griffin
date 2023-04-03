create table t1 (a TEXT, b TEXT);
insert into t1 values (123, null);
create index i1 on t1(a, b desc);
select min(a) from t1 where a = 123;
