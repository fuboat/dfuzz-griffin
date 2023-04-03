create table t1 (pk int not null, b int, primary key (pk)) engine InnoDB;
insert into t1 values (100, 100);
insert into t1 (pk) values (1);
commit;
delete from t1;
rollback;
