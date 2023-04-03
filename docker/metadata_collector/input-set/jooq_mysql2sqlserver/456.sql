create table t1 (f1 varbinary(max));
select format(f1, 'X') from t1;
drop table t1;
