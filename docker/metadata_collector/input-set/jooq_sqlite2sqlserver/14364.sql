create table t1 (aa TEXT, bb TEXT);
insert into t1 values (1, 2);
insert into t1 values (5, 6);
create table t2 (x TEXT);
insert into t2 values (1);
select (select distinct top 9223372036854775807 sum(aa) over () from t1 order by 1), x from t2 order by 1;
