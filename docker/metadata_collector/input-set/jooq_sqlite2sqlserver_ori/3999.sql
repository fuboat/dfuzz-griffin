create table t1 (x other, y other);
insert into t1 values (1, 1);
create index t1i1 on t1(x);
select x, 2 y into t2 from t1 where (rowid % 5) <> 0 order by rowid;
commit;
