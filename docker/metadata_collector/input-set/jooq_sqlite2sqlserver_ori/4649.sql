create table t1 (x other);
commit;
create index i1 on t1(x);
drop index I1;
