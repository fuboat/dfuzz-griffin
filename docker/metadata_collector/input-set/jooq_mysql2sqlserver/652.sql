create table t1 (a int, b varchar(1)) engine MyISAM;
insert into t1 values (7, 'q'), (2, null), (7, 'g'), (6, 'x');
drop table t1;
