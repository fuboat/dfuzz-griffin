create table t1 (a int not null, b other, c other, d other, primary key (a));
insert into t1 (a, b, c, d) values (1, 1, 2, 3), (2, 2, 3, 4), (3, 1, 2, 4), (4, 2, 3, 5), (5, 3, 4, 6), (6, 4, 5, 9);
create table t2 (x int not null, y other, primary key (x));
insert into t2 (x, y) values (1, 6), (2, 5), (3, 4), (4, 3), (5, 2), (6, 1);
