create table t0 (c0 as 2, c1 text, unique (c0), unique (c1), foreign key (c0) references t0 (c1));
create global temporary table tab (prim date not null, a int, comp as a, b int, x int, primary key (prim));
select * from [temp].sqlite_master where (tbl_name = 'tab' and type <> 'trigger') order by rowid;
select * from [temp].sqlite_master where (tbl_name = 'tab' and type <> 'trigger') order by rowid;
insert into tab (prim, a, b) values ('2001-01-01', 0, 0);
select * from tab;
merge into tab using (select '2001-01-01', 5) [t] ([prim], [b]) on prim = [t].[prim] when matched then update set b = [t].[b] when not matched then insert (prim, b) values ([t].[prim], [t].[b]);;
select * from tab;
