create table t1 (a other, b other);
insert into t1 values (0, 'first'), (99, 'fuzzy');
select a, case when t1.b = 'fuzzy' then 1 when not (t1.b = 'fuzzy') then 0 end x from t1 where x = 1;
select case when a = 99 then 1 when not (a = 99) then 0 end x, case when t1.b = 'fuzzy' then 1 when not (t1.b = 'fuzzy') then 0 end y, * from t1 where (x = 1 and y = 1);
select case when a = 99 then 1 when not (a = 99) then 0 end x, case when t1.b = 'first' then 1 when not (t1.b = 'first') then 0 end y, * from t1 where (x = 1 or y = 1) order by a;
select case when M.a = 99 then 1 when not (M.a = 99) then 0 end x, M.b, case when N.b = 'first' then 1 when not (N.b = 'first') then 0 end y, N.b from t1 M, t1 N where (x = 1 or y = 1) order by M.a, N.a;
select case when M.a = 99 then 1 when not (M.a = 99) then 0 end x, M.b, case when N.b = 'first' then 1 when not (N.b = 'first') then 0 end y, N.b from t1 M, t1 N where (x = 1 and y = 1) order by M.a, N.a;
select case when M.a = 99 then 1 when not (M.a = 99) then 0 end x, M.b, case when N.b = 'first' then 1 when not (N.b = 'first') then 0 end y, N.b from t1 M join t1 N on (x = 1 and y = 1) order by M.a, N.a;
select case when M.a = 99 then 1 when not (M.a = 99) then 0 end x, M.b, case when N.b = 'first' then 1 when not (N.b = 'first') then 0 end y, N.b from t1 M join t1 N on x = 1 order by M.a, N.a;
