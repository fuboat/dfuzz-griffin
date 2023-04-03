create table t1 (a int not null, b int, primary key (a)) engine InnoDB;
insert into t1 values (1, 2);
with VALUE as (select * from t1) insert into VALUE values (6, 3);
delete from t1 where a = 1;
