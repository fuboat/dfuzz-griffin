create table t1 (a other, b other);
insert into t1 values (1, 2);
select a, b, 'abc' from t1 union select b, a, 'xyz' from t1 order by 2, 3;
