create table t1 (x UNIQUE, y UNIQUE, z UNIQUE);
insert into t1 values (1, 2, 3);
insert into t1 values (2, 3, 4);
select * from t1;
