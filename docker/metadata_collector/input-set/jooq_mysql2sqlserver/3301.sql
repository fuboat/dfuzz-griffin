create table t3 (a int not null, b int, primary key (a)) engine InnoDB;
select * from t3 where a >= 30 order by a;
drop table t3;
