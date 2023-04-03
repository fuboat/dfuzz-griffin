insert into t1 values (1, 'one');
insert into t1 values (3, 'three');
insert into t1 values (5, 'five');
select * from t1 where a = 1;
select * from t1 where a = 3;
select * from t1 where a = 5;
select a, len(b) from t1 where a = 2;
select a, len(b) from t1 where a = 4;
