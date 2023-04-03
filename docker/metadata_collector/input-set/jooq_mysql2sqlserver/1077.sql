create table t2 (id int not null, primary key (id)) engine InnoDB;
insert into t2 values (1);
select count(*) EXPECT_1 from INFORMATION_SCHEMA.PROCESSLIST where (STATE like '%committing%' or STATE = 'Waiting for certification');
select count(*) EXPECT_1 from INFORMATION_SCHEMA.PROCESSLIST where STATE like '%Waiting for table metadata lock%';
select count(*) EXPECT_0 from t2;
select count(*) EXPECT_1 from t2;
select count(*) EXPECT_2 from INFORMATION_SCHEMA.PROCESSLIST where (STATE like '%committed%' or STATE = 'Waiting for certification');
drop table t2;
