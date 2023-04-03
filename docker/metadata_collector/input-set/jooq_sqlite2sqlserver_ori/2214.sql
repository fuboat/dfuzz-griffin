create table t1 (a other, b other, c other);
create index i1 on t1(a, b);
commit;
save transaction one;
save transaction two;
rollback transaction one;
commit;
