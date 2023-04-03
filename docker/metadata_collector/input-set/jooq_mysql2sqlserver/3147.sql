create table t1 (a int not null, b int, primary key (a)) engine InnoDB;
insert into t1 values (1, 0);
insert into t1 values (3, 1);
select * from t1 where a > 10 order by a;
select * from t1 where a > 10 order by a;
select * from t1 where a > 10 order by a;
select * from t1 where a >= 30 order by a;
