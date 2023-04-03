create table t2 (a int, b as (a % 10));
insert into t2 values (2, default);
