create table t1 (k int not null, v TEXT, primary key (k));
delete from t1 where k = 19;
create table t2 (a int not null, b TEXT, primary key (a));
insert into t2 values (456, '0123456789');
drop table t2;
