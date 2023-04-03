insert into techo values ('abc', 'def', 'ghi');
select rowid, * from techo;
insert into techo select ((cast(a as varchar(max)) + '.') + cast(rowid as varchar(max))), b, c from techo;
insert into techo select ((cast(a as varchar(max)) + 'x') + cast(rowid as varchar(max))), b, c from techo;
insert into techo select ((cast(a as varchar(max)) + 'y') + cast(rowid as varchar(max))), b, c from techo;
delete from techo where (oid % 3) = 0;
update techo set rowid = 100 where rowid = 1;
insert into techo (a, b) values ('hello', 'world');
delete from techo;
