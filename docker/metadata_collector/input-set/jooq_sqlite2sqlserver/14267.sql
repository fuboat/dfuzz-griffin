create table a (c UNIQUE);
insert into a values (4), (0), (9), (-9);
select a.c from a join a b on a.c = 4 join a e on a.c = e.c where a.c = (select (select (coalesce(lead(2) over (order by (select 1)), 0) + sum(d.c))) from a d where a.c = 1);
