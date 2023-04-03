create table t1 (x other);
create index i1 on t1(x);
drop index i1;
rollback;
