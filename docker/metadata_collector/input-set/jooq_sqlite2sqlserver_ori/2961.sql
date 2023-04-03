create table t1 (w other, x other not null, y other not null, z other, primary key (x, y));
create unique index zz on t1(z);
insert into t1 values ('a', 1, 1, 1);
insert into t1 values ('b', 2, 2, 2);
merge into t1 using (select 'c', 3, 3, 1) [t] ([unknown field 0], [unknown field 1], [unknown field 2], [unknown field 3]) on z = ? when matched then update set w = t1.w when not matched then insert values ([t].[unknown field 0], [t].[unknown field 1], [t].[unknown field 2], [t].[unknown field 3]);;
select * from t1;
merge into t1 using (select 'c', 2, 2, 3) [t] ([unknown field 0], [unknown field 1], [unknown field 2], [unknown field 3]) on (y = ? and x = ?) when matched then update set w = (cast(w as varchar(max)) + cast(w as varchar(max))) when not matched then insert values ([t].[unknown field 0], [t].[unknown field 1], [t].[unknown field 2], [t].[unknown field 3]);;
merge into t1 using (select 'c', 2, 2, 3) [t] ([unknown field 0], [unknown field 1], [unknown field 2], [unknown field 3]) on (y = ? and x = ?) when matched then update set w = (cast(w as varchar(max)) + cast(t1.w as varchar(max))) when not matched then insert values ([t].[unknown field 0], [t].[unknown field 1], [t].[unknown field 2], [t].[unknown field 3]);;
with tbl as (select * from t1) merge into t1 tbl using (select 'c', 2, 2, 3) [t] ([unknown field 0], [unknown field 1], [unknown field 2], [unknown field 3]) on (y = ? and x = ?) when matched then update set w = (cast(w as varchar(max)) + cast(tbl.w as varchar(max))) when not matched then insert values ([t].[unknown field 0], [t].[unknown field 1], [t].[unknown field 2], [t].[unknown field 3]);;
