create table t2 (f1 int not null, primary key (f1)) engine InnoDB;
begin transaction;
insert into t2 values (1);
drop table t2;
