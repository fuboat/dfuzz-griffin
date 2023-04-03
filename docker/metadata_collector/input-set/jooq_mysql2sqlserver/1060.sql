create table ten (f1 int) engine InnoDB;
insert into ten values (1), (2), (3), (4), (5), (6), (7), (8), (9), (10);
create table t1 (f1 int identity(1, 1) not null, f2 int, primary key (f1)) engine InnoDB;
select count(*) from t1;
update t1 set f2 = 1;
select count(*) from t1;
update t1 set f2 = 3;
update t1 set f2 = 4;
drop table ten;
