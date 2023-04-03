use mysqltest1;
begin try drop table t1 end try begin catch if error_number() != 3701 throw; end catch;
use mysqltest1;
drop database mysqltest1;
