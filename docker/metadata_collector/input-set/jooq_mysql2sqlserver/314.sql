insert into t1 values (null, 'not'), ('one', null), ('two', null), ('three', '');
select * from t1 where (f1 = 'one' and f2 is null);
drop table t1;
