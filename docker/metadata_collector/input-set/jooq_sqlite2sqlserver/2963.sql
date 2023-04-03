create unique index zz on excluded(z);
create index zz2 on excluded(z);
insert into excluded values ('a', 1, 1, 1);
insert into excluded values ('b', 2, 2, 2);
merge into excluded using (select 'hello', 1, 1, null) [t] ([unknown field 0], [unknown field 1], [unknown field 2], [unknown field 3]) on (x = ? and [a b] = ?) when matched then update set w = excluded.w when not matched then insert values ([t].[unknown field 0], [t].[unknown field 1], [t].[unknown field 2], [t].[unknown field 3]);;
select * from excluded;
with x1 as (select * from excluded) merge into excluded x1 using (select 'hello', 1, 1, null) [t] ([unknown field 0], [unknown field 1], [unknown field 2], [unknown field 3]) on (x = ? and [a b] = ?) when matched then update set w = x1.w when not matched then insert values ([t].[unknown field 0], [t].[unknown field 1], [t].[unknown field 2], [t].[unknown field 3]);;
with x1 as (select * from excluded) merge into excluded x1 using (select 'hello', 1, 1, null) [t] ([unknown field 0], [unknown field 1], [unknown field 2], [unknown field 3]) on (x = ? and [a b] = ?) when matched and excluded.w <> 'hello' then update set w = (cast(w as varchar(max)) + cast(w as varchar(max))) when not matched then insert values ([t].[unknown field 0], [t].[unknown field 1], [t].[unknown field 2], [t].[unknown field 3]);;
with x1 as (select * from excluded) merge into excluded x1 using (select 'hello', 1, 1, null) [t] ([unknown field 0], [unknown field 1], [unknown field 2], [unknown field 3]) on (x = ? and [a b] = ?) when matched and excluded.x = 1 then update set w = (cast(w as varchar(max)) + cast(w as varchar(max))) when not matched then insert values ([t].[unknown field 0], [t].[unknown field 1], [t].[unknown field 2], [t].[unknown field 3]);;
