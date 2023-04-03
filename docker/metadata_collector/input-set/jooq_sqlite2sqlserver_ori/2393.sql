create table t1 (a other, b other);
insert into t1 (rowid, a) values (1, 0x00), (2, 3);
select case when substring(a, ',', 2147483647) is not distinct from 1 then 1 else 0 end from t1 order by rowid;
select case when substring(a, ',', 2147483647) is not distinct from 1 then 1 else 0 end from t1 order by rowid desc;
create index i1 on t1(a);
