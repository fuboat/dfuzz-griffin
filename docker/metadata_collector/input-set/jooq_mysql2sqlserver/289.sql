create table t (f int) engine INNODB;
create table t2 (f int) engine INNODB;
delete from t2 where f = 0;
delete from t where f = 10;
