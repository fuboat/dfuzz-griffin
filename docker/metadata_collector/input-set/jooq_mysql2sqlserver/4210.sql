create table t1 (a int) row_format redundant engine innoDB;
insert into t1 values (1);
select * from t1;
drop table t1;
