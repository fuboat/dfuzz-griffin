create table t (label varchar(10), step int);
insert into T values ('a', 1);
insert into T values ('b', 1);
with cte(label, step) as (select distinct * from t union all select label, (step + 1) from cte where step < 3) select * from cte order by label, step;
with cte(label, step) as (select * from t union select label, (step + 1) from cte where step < 3) select * from cte order by label, step;
create table tworow (x other);
insert into tworow (x) values (1), (2);
delete from t where rowid = 2;
with cte(label, step) as (select * from t union all select distinct label, (step + 1) from cte, tworow where step < 3) select * from cte order by label, step;
