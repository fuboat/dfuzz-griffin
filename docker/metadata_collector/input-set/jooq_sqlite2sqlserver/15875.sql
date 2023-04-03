create table t1 (a int not null, primary key (a));
insert into t1 (a) values (1), (2), (3);
create table t2 (x int not null, y int, primary key (x));
insert into t2 (y) values (2), (3);
select * from t1 cross join t2 where (t2.y = t1.a and t1.a = t2.x);
