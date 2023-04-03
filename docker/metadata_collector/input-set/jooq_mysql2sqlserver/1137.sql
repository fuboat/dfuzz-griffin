create table t2 (f1 int not null, f2 int, primary key (f1)) engine InnoDB;
begin transaction;
alter table t2 drop column f2;
drop table t2;
