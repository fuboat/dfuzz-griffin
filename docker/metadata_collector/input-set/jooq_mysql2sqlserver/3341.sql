create table t1 (a int) engine MyISAM;
create global temporary table tmp1 (a int) engine MyISAM;
insert into t1 values (1);
insert into tmp1 values (2);
insert into t1 select * from tmp1;
insert into t1 values (3);
select * from t1;
drop table t1;
drop table tmp1;
