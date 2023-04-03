create table t5 (a other, b other, c other);
create index t5ab on t5(a, b);
select sum(44) over ();
select lead(44) over (order by (select 1));
