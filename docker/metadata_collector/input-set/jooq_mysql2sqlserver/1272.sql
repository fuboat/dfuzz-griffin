create table t1 (f1 int);
drop table t1;
select count(*) expect_1 from INFORMATION_SCHEMA.TABLES where TABLE_NAME = 't2';
select count(*) expect_1 from INFORMATION_SCHEMA.TABLES where TABLE_NAME = 't2';
select count(*) expect_1 from INFORMATION_SCHEMA.TABLES where TABLE_NAME = 't2';
select count(*) expect_1 from INFORMATION_SCHEMA.TABLES where TABLE_NAME = 't2';
select count(*) expect_1 from INFORMATION_SCHEMA.TABLES where TABLE_NAME = 't2';
