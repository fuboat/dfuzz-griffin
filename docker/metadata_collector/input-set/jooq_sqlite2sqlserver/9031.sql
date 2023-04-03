create table t1 (a int, b int);
insert into t1 (a, b) values (1, null), (null, null), (1, null);
create unique index t1b on t1(abs(b));
