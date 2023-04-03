create table t1 (x TEXT);
insert into t1 values (123);
select case ~(max(x)) when min(x) then 1 else max(x) end from t1;
