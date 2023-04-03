create table innodb_normal (c1 int, b char(20)) engine innodb;
commit;
select count(*) from innodb_normal;
commit;
commit;
commit;
commit;
drop table innodb_normal;
