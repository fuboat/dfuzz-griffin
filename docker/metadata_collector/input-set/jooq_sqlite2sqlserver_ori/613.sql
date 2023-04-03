create table t1 (k other);
create table log (k other, cte_map other, main_map other);
create table map (k other, v other);
insert into map values (1, 'main1'), (2, 'main2');
insert into t1 values (1);
insert into t1 values (2);
select k, cte_map, main_map, '|' from log order by k;
