create table t_8114 (Column_1 as (pi() + 5), Column_2 char(5)) engine innodb;
insert into t_8114 values (default, [aa]);
insert into t_8114 values (default, [bb]);
insert into t_8114 values (default, [ee]);
insert into t_8114 values (default, [pp]);
select * from t_8114;
alter table t_8114 drop column Column_1;
select * from t_8114;
drop table t_8114;
