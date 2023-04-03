create table t1 (x other);
insert into t1 values (99);
select sum((select 1 from (select 2 where x is null) [alias_128052490] where 0 <> 0)) from t1;
