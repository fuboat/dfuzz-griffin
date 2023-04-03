create table t (dummy int not null, a int, b int, primary key (dummy), unique (a)) engine InnoDB;
insert into t values (1, 1, 1), (3, 3, 3), (5, 5, 5);
select * from t with (rowlock, updlock) where a > 2;
drop table t;
