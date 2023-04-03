create table t1 (a int);
insert into t1 values (10), (10);
create table t2 (a int);
create table t1 (a int, b varchar(32));
insert into t1 values (10, 'b10');
select * from t1;
drop table t1;
drop table t2;
