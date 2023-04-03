create table ten (f1 int) engine InnoDB;
insert into ten values (1), (2), (3), (4), (5), (6), (7), (8), (9), (10), (11);
create table t1 (f1 varchar(128)) engine InnoDB;
drop table ten;
