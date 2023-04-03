create table t1 (x int, y real, check (x < 5), check (y > x));
insert into t1 values (3, 4);
select * from t1;
insert into t1 values (null, 6);
insert into t1 values (2, null);
delete from t1 where (x is null or x <> 3);
insert into t2 values (1, 2.2, 'three');
select * from t2;
