create table t1 (x other);
insert into t1 values ('a');
insert into t1 values ('A');
select count(case when x = 'a' then 1 end), count(case when x = 'A' then 1 end) from t1;
