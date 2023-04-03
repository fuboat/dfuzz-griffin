create table t1 (pk int identity(1, 1) not null, c varchar(256), primary key (pk)) engine INNODB;
commit;
create table t5 (pk int identity(1, 1) not null, c varchar(256), primary key (pk)) engine INNODB;
insert into t5 select * from t1;
select count(1) from t5;
