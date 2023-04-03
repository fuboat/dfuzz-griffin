create view v_processlist as select * from performance_schema.threads where type = 'FOREGROUND';
create table t1 (a int not null, b int, primary key (a)) engine InnoDB;
insert into t1 values (1, 0);
