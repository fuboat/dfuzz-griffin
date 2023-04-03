begin try drop table t1 end try begin catch if error_number() != 3701 throw; end catch;
create table char63_utf8 (i1 int not null, c char(63) character set utf8 not null, i2 int not null);
select * from char63_utf8;
