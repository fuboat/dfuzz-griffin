create table t1 (f1 int identity(1, 1) not null, f2 char(255), primary key (f1)) engine InnoDB;
begin transaction;
