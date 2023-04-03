create table t1 (a int not null, b other, c other, primary key (a));
with s(i) as (select 1 union all select (i + 1) from s where i < 50000) insert into t1 (a, b, c) select i, 123, 456 from s;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select count(*), c from t1 group by c;
