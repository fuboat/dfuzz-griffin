create table t1 (col1 int not null, col2 int, primary key (col1)) engine innodb;
insert into t1 values (1, 100);
select * from t1;
rollback;
rollback;
drop table t1;
