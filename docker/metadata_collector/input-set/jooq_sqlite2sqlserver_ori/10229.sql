create table t1 (a int not null, b other, primary key (a));
create table t2 (a int not null, b other, primary key (a));
select rootpage from sqlite_master;
delete from t1 where a = 123;
insert into t1 values (314159, 'sqlite');
select b from t1 where a = 314159;
