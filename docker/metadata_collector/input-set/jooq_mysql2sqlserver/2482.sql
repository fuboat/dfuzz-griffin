create global temporary table t (i int) union (t);
alter table t add extrac char(1);
drop table t;
