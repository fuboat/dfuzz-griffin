create table t2 (b other);
insert into t2 values (222);
update t1 set a = (a + 10000);
update t2 set b = (b + 20000);
