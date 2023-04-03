create table t1 (x text not null, y varbinary(max), unique (x));
rollback;
rollback;
