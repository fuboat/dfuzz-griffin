create table t1 (a TEXT, b TEXT);
create index t1a on t1(a);
insert into t1 values (1, 1), (2, 2), (3, 4);
select sql from sqlite_master where tbl_name = 'sqlite_stat1';
create view v1 as select * from t1;
create table t2 (x TEXT, y TEXT, z TEXT);
