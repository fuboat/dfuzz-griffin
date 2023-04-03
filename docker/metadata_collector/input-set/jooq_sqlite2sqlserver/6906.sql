create table t1 (x TEXT);
create index i1 on t1(x);
drop index i1;
rollback;
