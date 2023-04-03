begin try drop table t2 end try begin catch if error_number() != 3701 throw; end catch;
begin try drop table t3 end try begin catch if error_number() != 3701 throw; end catch;
create table t2 (a int identity(1, 1) not null, b int, primary key (a)) engine maria;
create table t3 (a int identity(1, 1) not null, name varchar(64) not null, old_a int, old_b int, rand_value float not null, primary key (a)) engine maria;
insert into t2 values (3, 0), (null, 0);
insert into t2 values (null, 0), (500, 0);
select * from t2;
select a, name, old_a, old_b, round(rand_value, 4, 1) from t3;
