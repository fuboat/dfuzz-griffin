create table t1 (i int) engine InnoDB;
insert into t1 values (1);
insert into t1 values (2);
delete from t1 where i = 1;
update t1 set i = 4 where i = 2;
drop table t1;
