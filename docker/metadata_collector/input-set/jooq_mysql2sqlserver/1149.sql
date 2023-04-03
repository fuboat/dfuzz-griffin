create table ten (f1 int) engine InnoDB;
insert into ten values (1), (2), (3), (4), (5), (6), (7), (8), (9), (10);
create table t1 (f1 int) engine InnoDB;
select count(*) EXPECT_0 from t1;
select count(*) EXPECT_1000 from t1;
drop table ten;
