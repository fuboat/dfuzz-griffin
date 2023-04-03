create table t1 (c1 int not null, primary key (c1)) engine INNODB;
insert into t1 values (1), (2), (3), (4), (5);
select * from t1;
