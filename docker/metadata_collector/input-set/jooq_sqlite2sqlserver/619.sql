create table t1 (a real);
insert into t1 (a) values (123);
create index t1x2 on t1(abs(a));
