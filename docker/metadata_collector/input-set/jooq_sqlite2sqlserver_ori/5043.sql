create table t810 (a other, check (a > 0));
create table t811 (b other, check (b between 5 and 10));
insert into t1 (a, b, c, d) values (1, 2, 4, 3), (2, 4, 6, 5), (3, 10, 30, 20);
