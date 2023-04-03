select @@global.init_slave my_column into t1;
select len(my_column) from t1;
drop table t1;
