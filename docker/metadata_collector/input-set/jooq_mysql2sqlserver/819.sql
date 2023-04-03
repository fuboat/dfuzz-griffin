begin try drop table t1 end try begin catch if error_number() != 3701 throw; end catch;
create table t1_1 (x int, b text); create index [t1_1_x_idx] on t1_1(x);;
create table t1_2 (x int, b text); create index [t1_2_x_idx] on t1_2(x);;
