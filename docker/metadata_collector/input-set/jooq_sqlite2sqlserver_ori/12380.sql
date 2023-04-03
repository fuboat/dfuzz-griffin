create table t1 (a other, b other, c other);
create index i1 on t1(c);
delete from t1;
rollback;
