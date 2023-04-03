create table t1 (a int not null, primary key (a)) engine InnoDB;
insert into t1 values (2);
delete from t1 where a = 10;
insert into t1 values (1);
drop table t1;
create table t1 (a int not null, primary key (a));
