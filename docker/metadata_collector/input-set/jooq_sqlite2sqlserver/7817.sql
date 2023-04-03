create table t1 (x TEXT, y TEXT);
insert into t1 values (1, 2);
create table t2 (a TEXT, b TEXT);
rollback;
