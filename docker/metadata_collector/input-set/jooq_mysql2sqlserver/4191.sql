create table t1 (c1 int identity(1, 1) not null, primary key (c1)) engine aria;
begin transaction;
insert into t1 (c1) values (2);
insert into t1 (c1) values (4);
begin transaction;
select * from t1 where c1 = 2;
drop table t1;
