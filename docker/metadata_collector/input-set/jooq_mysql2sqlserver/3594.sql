create table t2 (a int) engine InnoDB;
delete from t2 where a = 2;
insert into t2 values (1);
commit;
rollback;
drop table t2;
