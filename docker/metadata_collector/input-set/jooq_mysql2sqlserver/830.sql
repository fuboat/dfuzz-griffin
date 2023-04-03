create table t1 (f1 int not null, f2 char(255), f3 char(255), f4 char(255), f5 char(255)) engine INNODB;
insert into t1 values (1, [mysql], [mariadb], [batman], [superman]);
insert into t1 select * from t1;
insert into t1 select * from t1;
insert into t1 select * from t1;
insert into t1 select * from t1;
