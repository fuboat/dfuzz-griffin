create table innodb_normal (c1 bigint not null, b char(200)) engine innodb;
insert into innodb_normal (c1) values (1);
commit;
drop table innodb_normal;
