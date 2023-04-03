create table t1 (a other not null, b other not null, c other not null, d other, primary key (a, b, c));
insert into t1 (a, b, c, d) values (0, -2, 2, 3), (0, 2, 3, 4), (0, 5, 8, 10), (1, 7, 11, 13);
select d from t1 where (0 = a and b in (-17, -4, -3, 1, 5, 25, 7798));
