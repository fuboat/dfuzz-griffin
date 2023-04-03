begin try drop table t1 end try begin catch if error_number() != 3701 throw; end catch;
create table t1 (x text not null, y NOT null, primary key (x));
insert into t1 (x, y) values (1, 1), (2, 2), (3, 2), (4, 3);
