create table t1 (a other);
select substring(a, 4, lag(a, 7) over (partition by 'cf23' order by 2)) ca0 from t1 order by ca0;
