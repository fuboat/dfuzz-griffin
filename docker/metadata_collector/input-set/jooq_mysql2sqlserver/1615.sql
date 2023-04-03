create table bug40360 (a int) engine innodb;
insert into bug40360 values (1);
drop table bug40360;
