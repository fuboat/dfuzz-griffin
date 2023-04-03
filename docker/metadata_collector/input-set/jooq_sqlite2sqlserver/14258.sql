create table t0 (x TEXT);
create table t1 (a TEXT);
insert into t1 values (1000);
insert into t0 values (10000);
select * from (select sum(a) over () from t1 union all select x from t0) [alias_22746605];
