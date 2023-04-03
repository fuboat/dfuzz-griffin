create table t1 (a other, b other, c other);
insert into t1 values ('a', 'b', 'c');
create view v0 as with p as (select 1 from t1), g as (select 1 from p, t1) select 1 from g;
select * from v0;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
create view v2 as with i as (select 1 from p, t2), p as (select 1 from t2), g as (select 1 from (select * from i) [alias_55693762]) select 1 from g;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
