create table t1 (x TEXT);
commit;
create index i1 on t1(x);
drop index I1;
