create table t2 (id int identity(1, 1) not null, name varbinary(max), primary key (id));
update t2 set name = [samia] where id = 1;
drop table t2;
