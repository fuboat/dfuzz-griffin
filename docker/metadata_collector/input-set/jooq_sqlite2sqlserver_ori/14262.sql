insert into t1 values (1);
select b c from (select a b from (select a from t1 where (a = 1 or (select sum(a) over ()) <> 0)) [alias_71174373] where (b = 1 or b < 10)) [alias_50226479] where (c = 1 or c >= 10);
