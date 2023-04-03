create table t1 (a other, b other);
create table t2 (c other, d other);
create table t3 (e other, f other);
insert into t1 values (1, 1);
insert into t2 values (1, 1);
insert into t3 values (1, 1);
select case when d in (select sum(c) over (order by (e + c)) from t3) then 1 when not (d in (select sum(c) over (order by (e + c)) from t3)) then 0 end from (select * from t2) [alias_30307930];
select case when d in (select sum(c) over (partition by d order by (e + c)) from t3) then 1 when not (d in (select sum(c) over (partition by d order by (e + c)) from t3)) then 0 end from (select * from t2) [alias_30307930];
