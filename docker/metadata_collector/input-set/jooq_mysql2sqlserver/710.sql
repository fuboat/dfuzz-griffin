create table t1 (a int not null, b int not null, primary key (a)) row_format redundant engine InnoDB;
alter table t1 add c int;
update t1 set b = -3 where a = 3;
select * from t1;
drop table t1;
