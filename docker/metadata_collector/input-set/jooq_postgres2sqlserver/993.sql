begin try drop table ppln_uniqviol end try begin catch if error_number() != 3701 throw; end catch;
create table ppln_uniqviol (id bigint not null, idata bigint, primary key (id));
