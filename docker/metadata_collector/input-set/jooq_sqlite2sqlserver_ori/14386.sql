create table t1 (a int not null, b UNIQUE, c other, primary key (a));
insert into t1 values (1, 2, 3);
insert into t1 values (2, 'hello', 'world');
insert into t1 values (3, 4.53, null);
select * from t1;
select * from t1;
