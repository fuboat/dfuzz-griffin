create table t1 (a int not null, b int, primary key (a), unique (b)) engine InnoDB;
insert into t1 values (1, 1);
delete from t1;
commit;
rollback;
commit;
commit;
drop table t1;
