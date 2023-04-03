create table t1 (a int not null, b TEXT, primary key (a));
create table t2 (a int not null, b TEXT, primary key (a));
insert into t2 select * from t1;
delete from t1;
