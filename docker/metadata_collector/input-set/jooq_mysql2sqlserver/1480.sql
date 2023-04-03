create table t (i int not null, primary key (i)) engine INNODB;
insert into t values (2);
insert into t values (1);
insert into t values (0);
delete from t where i = 0;
commit;
drop table t;
