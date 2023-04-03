create table t1 (x int, y int, z text);
create index t1i1 on t1(y, z);
insert into t1 values (1, 2, 'three');
create table t2 (a int, b text);
insert into t2 values (2, 'two');
select * from sqlite_stat1 order by 1, 2;
delete from sqlite_stat1;
insert into sqlite_stat1 values ('t1', 't1i1', '250000 50000 30');
select * from t1 where y in (select a from t2);
