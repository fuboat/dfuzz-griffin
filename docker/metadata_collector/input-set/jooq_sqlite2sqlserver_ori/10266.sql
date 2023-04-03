create table t3 (x other, y other);
insert into t3 values (1, 2);
select y from t3 where y > 10;
insert into t3 values (11, 12);
insert into t3 values (3, 4);
select * from t3 order by x;
