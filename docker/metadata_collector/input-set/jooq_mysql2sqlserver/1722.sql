create table t1 (f1 int, f2 varchar(256)) engine innodb;
insert into t1 values (1, 'MariaDB'), (2, 'Robot'), (3, 'Science');
insert into t1 select * from t1;
create table t2 (f1 int, f2 varchar(256)) engine innodb;
insert into t2 select * from t1;
