create table t1 (a int not null, b char(200), primary key (a)) engine innodb;
select * from t1;
drop table t1;
