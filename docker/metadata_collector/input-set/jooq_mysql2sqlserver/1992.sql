begin try drop table t1 end try begin catch if error_number() != 3701 throw; end catch;
create table t1 (a int) engine innodb;
rollback;
insert into [t1] values (1);
save transaction [sv1];
drop table t1;
