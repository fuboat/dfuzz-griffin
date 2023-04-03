create table t1 (a int not null, primary key (a)) engine InnoDB;
insert into t1 values (1);
insert into t1 values (3);
insert into t1 values (4);
insert into t1 values (5);
select * from t1;
insert into t1 values (8);
insert into t1 values (9);
insert into t1 values (10);
