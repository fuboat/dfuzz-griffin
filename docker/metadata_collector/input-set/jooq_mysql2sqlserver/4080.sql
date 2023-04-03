create table t1 (c1 varchar(10) null); begin try declare @u varchar(max) = schema_name(); exec sp_addextendedproperty 'MS_Description', 'This is a VARCHAR column', 'schema', @u, 'table', 't1', 'column', 'c1' end try begin catch exec sp_updateextendedproperty 'MS_Description', 'This is a VARCHAR column', 'schema', @u, 'table', 't1', 'column', 'c1' end catch;;
drop table t1;
create table t1 (c1 binary(10) null); begin try declare @u varchar(max) = schema_name(); exec sp_addextendedproperty 'MS_Description', 'This is a BINARY column', 'schema', @u, 'table', 't1', 'column', 'c1' end try begin catch exec sp_updateextendedproperty 'MS_Description', 'This is a BINARY column', 'schema', @u, 'table', 't1', 'column', 'c1' end catch;;
drop table t1;
create table t1 (c1 varbinary(10) null); begin try declare @u varchar(max) = schema_name(); exec sp_addextendedproperty 'MS_Description', 'This is a VARBINARY column', 'schema', @u, 'table', 't1', 'column', 'c1' end try begin catch exec sp_updateextendedproperty 'MS_Description', 'This is a VARBINARY column', 'schema', @u, 'table', 't1', 'column', 'c1' end catch;;
drop table t1;
