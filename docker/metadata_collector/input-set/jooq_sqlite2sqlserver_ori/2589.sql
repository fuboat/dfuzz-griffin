create table t1 (x0 other, x1 other, x2 other, x3 other, x4 other, x5 other, x6 other, x7 other, x8 other, x9 other);
insert into t1 values (0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
insert into t1 select * from t1;
update t1 set x0 = 1, x1 = 1, x2 = 1, x3 = 1, x4 = 1, x5 = 1, x6 = 1, x7 = 1, x8 = 1, x9 = 1;
update t1 set x0 = 2, x1 = 2, x2 = 2, x3 = 2, x4 = 2, x5 = 2, x6 = 2, x7 = 2, x8 = 2, x9 = 2;
