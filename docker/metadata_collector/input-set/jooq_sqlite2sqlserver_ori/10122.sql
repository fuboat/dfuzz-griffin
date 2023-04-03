create table t1 (a other, b other);
create table t2 (a other, b other);
insert into t1 values (1, 2);
insert into t2 values (1, 2);
commit;
insert into t1 values (3, 4);
commit;
