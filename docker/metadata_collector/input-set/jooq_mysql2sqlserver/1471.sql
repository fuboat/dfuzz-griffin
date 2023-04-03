create table t1 (id int identity(1, 1) not null, not_id int, data char(255), data2 varbinary(max), primary key (id)) engine INNODB;
delete from t1 where (id % 2) = 1;
commit;
