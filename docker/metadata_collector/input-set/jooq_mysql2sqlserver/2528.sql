begin try drop table test.no_index_tab_1 end try begin catch if error_number() != 3701 throw; end catch;
begin try drop table test.no_index_tab_2 end try begin catch if error_number() != 3701 throw; end catch;
