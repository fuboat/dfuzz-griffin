begin try drop database db_datadict_2 end try begin catch if error_number() != 2714 throw; end catch;
begin try drop database db_datadict_3 end try begin catch if error_number() != 2714 throw; end catch;
create database db_datadict_2;
create database db_datadict_3;
drop database db_datadict_2;
drop database db_datadict_3;
