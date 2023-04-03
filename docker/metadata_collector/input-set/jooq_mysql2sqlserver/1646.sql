insert into [bug59410_1] values (1), (2), (3);
select 1 from [bug59410_1] with (rowlock, updlock) where [a] <> any (select 1 from [bug59410_1] with (rowlock, updlock) where [a] <> 1);
drop table bug59410_1;
create table bug59410_2 ([a] char(1), [b] int) engine innodb;
insert into bug59410_2 values ('0', 0);
begin transaction;
drop table bug59410_2;
