create table t5 (a TEXT, b TEXT);
create table t6 (c TEXT, d TEXT);
begin try drop table temp.t592690916721053953805701627921227776 end try begin catch if error_number() != 3701 throw; end catch;
begin try drop table temp.t592690916721053953805701627921227776 end try begin catch if error_number() != 3701 throw; end catch;
