create table t1 (a other, b other);
insert into t1 values (2, 1);
insert into t1 values (33, 3);
create table t2 (x other, y other);
insert into t2 values (123, 2);
insert into t2 values (4, 4);
select a from (select a, b from t1 union all select x, y from t2 order by 2) [alias_49764802];
