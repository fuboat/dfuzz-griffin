create table t1 (x TEXT);
create table t2 (x UNIQUE);
insert into t2 values (1), (2), (3);
drop table t1;
