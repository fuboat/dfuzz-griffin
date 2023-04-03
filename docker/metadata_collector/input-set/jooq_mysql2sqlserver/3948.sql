create table t1 (a int) engine InnoDB;
begin transaction;
insert into t1 values (1);
insert into t1 values (2);
commit;
select * from t1;
drop table t1;
