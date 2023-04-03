create table t1 (a int, b int);
insert into t1 values (1, 1), (2, 2);
use test_ignore;
create table t2 (a int, b int);
insert into t2 values (3, 3), (4, 4);
drop database test_ignore;
