create table t1 (a TEXT, b TEXT, c TEXT);
create index i1 on t1(a, b);
commit;
save transaction one;
save transaction two;
rollback transaction one;
commit;
