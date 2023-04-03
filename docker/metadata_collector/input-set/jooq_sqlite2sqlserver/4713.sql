create table t0 (a TEXT, b TEXT);
create index t0a on t0(a);
insert into t0 values (10, 10), (10, 11), (10, 12);
