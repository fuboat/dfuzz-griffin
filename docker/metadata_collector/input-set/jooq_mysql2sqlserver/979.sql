create table t1 (f1 int not null, primary key (f1)) engine InnoDB;
create table t2 (f1 int not null, primary key (f1)) engine InnoDB;
select count(*) from t1;
select count(*) from t2;
drop table t1;
drop table t2;
