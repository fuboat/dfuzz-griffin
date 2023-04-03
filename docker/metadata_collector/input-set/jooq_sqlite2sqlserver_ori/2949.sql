create table xyz (a int not null, b other, c other, d other, primary key (a));
create unique index xyz1 on xyz(d, c, ((b) collate nocase));
insert into xyz values (10, 1, 1, 'one');
merge into xyz using (select 11, 1, 1, 'one') [t] ([unknown field 0], [unknown field 1], [unknown field 2], [unknown field 3]) on (b = ? and c = ? and d = ?) when not matched then insert values ([t].[unknown field 0], [t].[unknown field 1], [t].[unknown field 2], [t].[unknown field 3]);;
[ The ON DUPLICATE KEY IGNORE/UPDATE clause cannot be emulated when inserting into non-updatable tables : xyz ];
merge into xyz using (select 11, 1, 1, 'one') [t] ([unknown field 0], [unknown field 1], [unknown field 2], [unknown field 3]) on (b = ? and c = ? and d = ?) when not matched then insert values ([t].[unknown field 0], [t].[unknown field 1], [t].[unknown field 2], [t].[unknown field 3]);;
select * from xyz;
