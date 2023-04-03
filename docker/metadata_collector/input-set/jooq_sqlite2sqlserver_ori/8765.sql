begin transaction;
create table t1 (a other, b other, c other);
insert into [t1] values (1, 'one', 'I');
create table t2 (d other, e other, f other);
insert into [t2] values (5, 'ten', 'XX');
insert into [t2] values (6, null, null);
create index i1 on t1(b, a);
commit;
select * from t2 union all select * from t1 where a < 5 order by 2, 1;
