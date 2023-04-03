select null;
select null, null;
select null, null, null, 1, 2, 3, null, null;
select case when 1 is null then 1 else 0 end;
select case when 2 is not null then 1 else 0 end;
select case when 1 is null then 1 else 0 end, case when 2 is null then 1 else 0 end, case when 3 is not null then 1 else 0 end, case when 4 is not null then 1 else 0 end;
create table foo (a int default null, b int not null default 1, c int not null);
drop table foo;
