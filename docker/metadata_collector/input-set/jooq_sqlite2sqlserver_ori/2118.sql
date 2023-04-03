create global temporary table t0 (a other);
select * from [temp].sqlite_master where (tbl_name = 't0' and type <> 'trigger') order by rowid;
select * from [temp].sqlite_master where (tbl_name = 't0' and type <> 'trigger') order by rowid;
create table t1 (x other);
with c(x) as (select [v].[c1] from (values (1)) [v] ([c1]) union all select (x + 1) from c where x < 1000) insert into t1 (x) select rand() from c;
