create table bug53674 (a int) engine innodb;
insert into bug53674 values (1), (2);
begin transaction;
select * from bug53674 with (rowlock, updlock);
select * from bug53674 where a = (select a from bug53674 where a > 1);
drop table bug53674;
