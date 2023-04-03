rollback;
with n(n) as (select 1 union all select (n + 1) from n where n < 10), s(s) as (select 1 union all select (s + 1) from s where s < 10) select (select n from (values (1)) x ([c1]), (select n from (select n from n) n order by n offset (s - 1) rows fetch next 1 rows only) y) z from (select s from s) s;
