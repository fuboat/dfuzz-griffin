create table t1 (keyc int not null, c char(100), primary key (keyc)) engine innodb;
update t1 set c = 'MariaDB';
update t1 set c = 'InnoDB';
commit;
drop table t1;
