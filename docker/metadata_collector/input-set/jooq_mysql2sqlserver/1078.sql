create table t1 (f1 int identity(1, 1) not null, f2 int, primary key (f1)) engine InnoDB;
select count(distinct f1) from t1;
select count(distinct f1) from t1;
select count(distinct f1) EXPECT_30000 from t1;
