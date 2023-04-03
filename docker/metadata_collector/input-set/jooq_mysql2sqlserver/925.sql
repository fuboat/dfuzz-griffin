create table t1 (f1 int not null, primary key (f1)) engine InnoDB;
select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from INFORMATION_SCHEMA.PROCESSLIST where (USER = 'system user' and STATE = 'Waiting for table metadata lock');
drop table t1;
