create table example (A int not null, B int not null, C int, primary key (A, B));
begin try drop table temp.t592690916721053953805701627921227776 end try begin catch if error_number() != 3701 throw; end catch;
begin try drop table temp.t592690916721053953805701627921227776 end try begin catch if error_number() != 3701 throw; end catch;
