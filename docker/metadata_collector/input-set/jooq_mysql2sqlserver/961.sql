create table t3 (c1 varchar(10));
insert into t3 values (1);
drop table t3;
select @@default_storage_engine;
create table t3 (c1 varchar(10)) engine InnoDB;
drop table t3;
