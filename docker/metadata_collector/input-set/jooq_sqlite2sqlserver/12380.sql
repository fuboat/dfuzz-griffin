create table t1 (a TEXT, b TEXT, c TEXT);
create index i1 on t1(c);
delete from t1;
rollback;
