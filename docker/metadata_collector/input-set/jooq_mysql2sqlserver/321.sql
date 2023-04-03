create table [t1] ([c1] char(1) default null, [c2] char(10) default null) engine innodb default charset latin1; create index [t1_c1_idx] on [t1]([c1]);;
insert into [t1] values ('3', null);
select * from [t1] with (rowlock, updlock) where [c1] = '3';
drop table [t1];
