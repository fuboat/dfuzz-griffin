with t1(x) as (select 111), t2(y) as (select 222), t3(z) as (select * from t2 where 0 = 1 union all select * from t2) select * from t1, t3;
