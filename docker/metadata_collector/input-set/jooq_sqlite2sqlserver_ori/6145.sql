create table t1 (a other not null, b other not null, primary key (a, b));
create index i1 on t1(b);
insert into t1 values (0, 0);
with rows(i, j) as (select 1, 1 union all select (i + 1), (j + i) from rows where i < 10) insert into t1 select * from rows;
update t1 set b = (b + 1) where a < 5;
delete from t1 where a > 6;
create unique index i2 on t1(a);
commit;
