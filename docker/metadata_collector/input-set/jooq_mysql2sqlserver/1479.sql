begin transaction;
commit;
create table t2 (f1 int not null, f2 int, primary key (f1));
drop table t2;
