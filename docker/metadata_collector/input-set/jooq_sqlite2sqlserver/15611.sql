create table [test] ([letter] varchar(1) not null, [number] int not null, primary key ([letter]));
insert into [test] ([letter], [number]) values ('b', 1);
insert into [test] ([letter], [number]) values ('a', 2);
insert into [test] ([letter], [number]) values ('c', 2);
select distinct [number] from (select top 1 [letter], [number] from [test] order by [letter], [number]) [test];
