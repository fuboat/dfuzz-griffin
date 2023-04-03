create table t1 (a other, b other);
insert into t1 values (1, 'one');
insert into t1 values (2, 'two');
insert into t1 values (3, 'three');
create index i1 on t1((cast(b as varchar(max)) + 'x'));
create index i2 on t1((a + 1));
