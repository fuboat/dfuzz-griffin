create table t1 (a other);
create table t2 (a other, b other, c other);
select case when exists (select top 9223372036854775807 1 from t1 order by sum(a) over ()) then 1 else 0 end from t1;
select sum(a) over () from t2 order by case when exists (select top 9223372036854775807 1 from t2 order by sum(a) over ()) then 1 else 0 end;
