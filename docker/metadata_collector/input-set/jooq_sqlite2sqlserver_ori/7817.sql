create table t1 (x other, y other);
insert into t1 values (1, 2);
create table t2 (a other, b other);
rollback;
