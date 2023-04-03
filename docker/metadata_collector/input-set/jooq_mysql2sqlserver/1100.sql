create table t1 (f1 int) engine InnoDB;
alter table t1 add primary key (f1);
select max(f1) EXPECT_299999 from t1;
select max(f1) EXPECT_299999 from t1;
drop table t1;
