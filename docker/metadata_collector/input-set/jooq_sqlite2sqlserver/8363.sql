with w1(a, b) as (select 1, 1 union all select (a + 1), ((b + (2 * a)) + 1) from w1) select top 5 * from w1;
