create table t0 (c0 as 0, c1 other, c2 other);
insert into t0 (c1) values (0);
select * from t0;
update t0 set c1 = 0, c2 = 0 where c0 >= 0;
