create table t1 (a other, b other);
insert into t1 values (1, 'abc');
insert into t1 values (2, 'def');
insert into t1 values (3, 'ghi');
select a from t1 where (len(b) < 10 and b <> 'def') order by a;
