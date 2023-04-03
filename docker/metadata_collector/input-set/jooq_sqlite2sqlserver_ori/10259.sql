insert into t0 values (0, 0, 0), (11, 5, 5);
update t0 set c1 = c0, c3 = c0;
select *, '|' from t0 order by c0;
