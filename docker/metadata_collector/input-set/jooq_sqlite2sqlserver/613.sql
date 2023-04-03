create table t1 (k TEXT);
create table log (k TEXT, cte_map TEXT, main_map TEXT);
create table map (k TEXT, v TEXT);
insert into map values (1, 'main1'), (2, 'main2');
insert into t1 values (1);
insert into t1 values (2);
select k, cte_map, main_map, '|' from log order by k;
