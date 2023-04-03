create table t5 (a TEXT, b TEXT, c TEXT);
create index t5ab on t5(a, b);
select sum(44) over ();
select lead(44) over (order by (select 1));
