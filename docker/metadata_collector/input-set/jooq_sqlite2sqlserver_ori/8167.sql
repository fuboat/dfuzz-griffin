create table t1 (a other, b other);
insert into t1 values (1, 2), (3, 4);
select min(sum(a)) over () from t1 group by a;
select (select x union select sum(avg((select x from v1))) over ()) from v1;
