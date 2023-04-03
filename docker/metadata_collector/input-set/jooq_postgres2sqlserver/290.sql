with s(s) as (select 0 union all select (s + 1) from s where s < 9) insert into test_tablesample select i, replicate(cast(i as text), 200) from (select s from s) s (i);
