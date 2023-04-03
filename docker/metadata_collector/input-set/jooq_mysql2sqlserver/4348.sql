begin try drop table test.no_index_tab end try begin catch if error_number() != 3701 throw; end catch;
