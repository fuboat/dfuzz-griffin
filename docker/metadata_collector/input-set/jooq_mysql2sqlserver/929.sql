create table t1 (i int identity(1, 1) not null, c char(32) default 'dummy_text', primary key (i)) engine InnoDB default charset latin1;
insert into t1 (i) values (null);
select * from t1;
insert into t1 (i) values (null), (null), (null);
select * from t1;
insert into t1 (i) values (null), (null), (null);
insert into t1 (i) values (null), (null), (null);
select * from t1;
