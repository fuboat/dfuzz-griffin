create table t9 (a other, b other, c other);
create table t10 (a other, b other, c other);
create trigger t9t on t9 after insert as begin begin update t10 set a = new.a where b = new.b; end; end;;
begin try drop table temp.t592690916721053953805701627921227776 end try begin catch if error_number() != 3701 throw; end catch;
begin try drop table temp.t592690916721053953805701627921227776 end try begin catch if error_number() != 3701 throw; end catch;
