create table t1 (a other, b other);
create table t2 (c other, d other);
select max(t1.a), (select 'xyz' from (select * from t2 where 0 <> 0) [alias_76572257] where t1.b = 1) from t1;
