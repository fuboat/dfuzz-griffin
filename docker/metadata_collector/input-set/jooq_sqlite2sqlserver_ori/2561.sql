create table t1 (a other, b other);
insert into t1 values (1, 2);
insert into t1 values (1, 3);
select count(case when b > 2 then 1 end) from (select * from t1) [alias_30307929];
select count(case when b > 2 then 1 end) over () from (select * from t1) [alias_30307929];
select count(case when b > 2 then 1 end) over (order by b) from (select * from t1) [alias_30307929];
