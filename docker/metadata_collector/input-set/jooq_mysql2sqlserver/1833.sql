create table bug38999_2 (a int not null, b int not null, primary key (a)) engine innodb; create index [bug38999_2_b_idx] on bug38999_2(b);;
insert into bug38999_2 values (1, 1), (2, 2), (3, 3), (4, 4), (5, 5), (6, 6), (7, 7), (8, 8), (9, 9);
select * from bug38999_2;
