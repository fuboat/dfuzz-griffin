create table t1 (a other, b other);
create index i1 on t1(a);
create index i2 on t1(b);
commit;
select * from t1 where a < 500;
select * from t1 where (b = 810000 and not (a < 500));
select * from t1 where a < 90000;
select * from t1 where (b = 8100000000 and not (a < 90000));
