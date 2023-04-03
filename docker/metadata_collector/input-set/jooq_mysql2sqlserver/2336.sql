create table t1 (a int not null, primary key (a)) engine InnoDB;
insert into t1 values (42);
delete from t1;
select * from t1;
insert into t1 values (0), (123);
delete from t1 where a > 0;
delete from t1 where a = 0;
drop table t1;
