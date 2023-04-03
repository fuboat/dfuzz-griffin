create table t1 (f1 int not null, primary key (f1)) engine InnoDB;
drop table t1;
create view v as select * from openjson('{"a":0}', [$]) with (a decimal(1, 1) '$.a') foo;
drop view v;
