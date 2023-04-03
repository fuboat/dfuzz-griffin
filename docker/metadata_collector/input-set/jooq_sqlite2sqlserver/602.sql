create table t1 (x TEXT);
insert into t1 values (7), (6), (5), (4), (3), (2), (1);
create table t2 (x TEXT);
insert into t2 values ('b'), ('a');
select x, count(*) over (order by x) from t1;
select * from t2, (select x, count(*) over (order by x) from t1) [alias_102689631];
