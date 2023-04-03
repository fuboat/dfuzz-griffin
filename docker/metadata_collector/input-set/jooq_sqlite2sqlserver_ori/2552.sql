create table t1 (a other);
create index i1 on t1(a);
create table t2 (a other);
insert into t2 values (1);
insert into t2 values (2);
save transaction a;
insert into t2 values (3);
rollback transaction a;
commit;
