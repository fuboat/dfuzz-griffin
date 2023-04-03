create table t1 (a int not null, b int, primary key (a)) engine InnoDB;
create global temporary table t2 (a int not null, primary key (a)) engine MEMORY;
commit;
insert into t2 values (1);
insert into t1 select a, (a * 10) from t2;
drop table t2;
drop table t1;
