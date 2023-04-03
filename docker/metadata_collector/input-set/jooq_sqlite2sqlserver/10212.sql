create table t1 (id int not null, a int, b int, c int, primary key (id));
insert into t1 values (10, 1, 2, 5);
insert into t1 values (20, 1, 3, 5);
insert into t1 values (30, 1, 2, 4);
insert into t1 values (40, 1, 3, 4);
insert into sqlite_stat1 values ('t1', 't1x', '84000 3 2 1');
create index t1x on t1(a, b, c);
select * from t1 where (a = 1 and b in (2, 3) and c between 4 and 5) order by id;
