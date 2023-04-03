begin try drop table t2_tmp end try begin catch if error_number() != 3701 throw; end catch;
begin try create global temporary table t1_tmp (t1 varchar(400) default null) engine InnoDB default charset utf8 end try begin catch if error_number() != 2714 throw; end catch;
begin try create global temporary table t2_tmp (t2 varchar(16) not null) engine InnoDB default charset utf8 end try begin catch if error_number() != 2714 throw; end catch;
drop table t1_tmp;
drop table t2_tmp;
