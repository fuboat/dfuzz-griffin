create table t1 (a other);
create table t2 (b other);
create table t3 (c other);
insert into t1 values (0);
insert into t2 values (5);
select min((select b from t2 union select x from (select x from (select 1 x where t1.a = 1 union all select c from t3) [alias_80304242]) [alias_60665191])) from t1;
