select name from sqlite_master where type <> 'meta' order by name;
select name from sqlite_master where type <> 'meta' order by name;
select name from sqlite_master where type <> 'meta' order by name;
begin try drop table test009 end try begin catch if error_number() != 3701 throw; end catch;
begin try drop table sqlite_stat1 end try begin catch if error_number() != 3701 throw; end catch;
begin try drop table sqlite_stat2 end try begin catch if error_number() != 3701 throw; end catch;
begin try drop table sqlite_stat3 end try begin catch if error_number() != 3701 throw; end catch;
begin try drop table sqlite_stat4 end try begin catch if error_number() != 3701 throw; end catch;
