create table t1 (a other, b text);
insert into t1 values ('A', 1), ('A', 2), ('2', 1), ('2', 2);
select b, case when b = count(*) then 1 when not (b = count(*)) then 0 end, '1,2' from t1 group by b;
