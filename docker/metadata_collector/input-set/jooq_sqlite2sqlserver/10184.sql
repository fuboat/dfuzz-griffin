create table t1 (a int not null, primary key (a));
insert into t1 values (1);
insert into t1 values (2);
select name from sqlite_master;
select a from t1 order by a;
