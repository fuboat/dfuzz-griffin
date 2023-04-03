create table t (a int not null, b int, c int, d int, e int, primary key (a)) engine InnoDB;
insert into t values (1, 2, 3, 4, 5);
select * from t;
alter table t add b int not null;
select * from t;
select * from t;
drop table t;
