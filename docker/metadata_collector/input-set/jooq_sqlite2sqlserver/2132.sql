create table t1 (a TEXT);
create table t2 (b TEXT);
create table t3 (c TEXT);
insert into t1 values (0);
insert into t2 values (5);
select min((select b from t2 union select x from (select x from (select 1 x where t1.a = 1 union all select c from t3) [alias_80304242]) [alias_60665191])) from t1;
