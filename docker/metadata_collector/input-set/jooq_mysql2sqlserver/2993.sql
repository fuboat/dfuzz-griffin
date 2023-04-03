insert into t100 values ('old data');
create table t100 (pk varchar(100)) engine innodb;
select count(*), 'before slave start' from t100;
select count(*), 'after slave start' from t100;
select count(*) from t100;
drop table t100;
insert into t1 values (1), (2), (3);
select * from t1;
drop table t1;
