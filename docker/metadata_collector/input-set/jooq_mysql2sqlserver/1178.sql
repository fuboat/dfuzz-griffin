create table ten (f1 int);
insert into ten values (1), (2), (3), (4), (5), (6), (7), (8), (9), (10);
begin transaction;
drop table ten;
