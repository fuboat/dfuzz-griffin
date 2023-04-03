begin try drop database [���{��] end try begin catch if error_number() != 2714 throw; end catch;
begin try drop database [�\�\�\] end try begin catch if error_number() != 2714 throw; end catch;
create database [���{��];
create database [�\�\�\];
select schema_name from information_schema.schemata where schema_name <> 'mtr' order by schema_name;
use [���{��];
use [�\�\�\];
drop database [���{��];
drop database [�\�\�\];
