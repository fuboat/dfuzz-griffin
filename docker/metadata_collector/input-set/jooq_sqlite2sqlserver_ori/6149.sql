create table t1 (a int not null, b other, primary key (a));
create table t2 (x other);
insert into t1 values (1, null);
insert into t1 values (2, null);
insert into t1 values (3, null);
insert into t2 values ('a'), ('b');
select * from t1;
