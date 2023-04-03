create table t1 (a int not null, b int, c int, primary key (a), unique (b)) engine innodb;
insert into t1 values (1, 1, 1);
[ The ON DUPLICATE KEY IGNORE/UPDATE clause cannot be emulated when inserting into non-updatable tables : t1 ];
select * from t1;
drop table t1;
