create table t1 (x other, y other);
insert into t1 values (1, 2);
commit;
insert into t1 values (3, 4);
