create table t1 (id int not null, primary key (id));
create table t2 (x int, y int);
insert into t1 values (1), (2), (4), (9);
insert into t2 values (3, 7), (4, 25), (5, 99);
select * from t1 order by id;
