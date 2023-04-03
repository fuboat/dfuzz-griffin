create table t1 (id int identity(1, 1) not null, i int, primary key (id)) engine InnoDB;
insert into t1 (i) values (-1);
select * from t1;
select * from t1;
select * from t1;
drop table t1;
