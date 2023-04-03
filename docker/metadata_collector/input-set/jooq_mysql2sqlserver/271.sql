begin try drop table t2 end try begin catch if error_number() != 3701 throw; end catch;
create table t1 (a int);
select @@SESSION.BINLOG_FORMAT;
insert into t1 values (1);
insert into t2 values (2);
drop table t1;
drop table t2;
