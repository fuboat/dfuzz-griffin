create table t1 (c1 int identity(1, 1) not null, primary key (c1)) engine InnoDB;
insert into t1 values (null);
insert into t1 values (null);
insert into t1 values (null);
select * from t1;
insert into t1 values (null);
insert into t1 values (null);
select * from t1;
drop table t1;
