create table t1 (c1 varchar(10) null); begin try declare @u varchar(max) = schema_name(); exec sp_addextendedproperty 'MS_Description', 'This table has a VARCHAR column', 'schema', @u, 'table', 't1', default, default end try begin catch exec sp_updateextendedproperty 'MS_Description', 'This table has a VARCHAR column', 'schema', @u, 'table', 't1', default, default end catch;;
drop table t1;
create table t1 (c1 binary(10) null); begin try declare @u varchar(max) = schema_name(); exec sp_addextendedproperty 'MS_Description', 'This table has a BINARY column', 'schema', @u, 'table', 't1', default, default end try begin catch exec sp_updateextendedproperty 'MS_Description', 'This table has a BINARY column', 'schema', @u, 'table', 't1', default, default end catch;;
drop table t1;
create table t1 (c1 varbinary(10) null); begin try declare @u varchar(max) = schema_name(); exec sp_addextendedproperty 'MS_Description', 'This table has a VARBINARY column', 'schema', @u, 'table', 't1', default, default end try begin catch exec sp_updateextendedproperty 'MS_Description', 'This table has a VARBINARY column', 'schema', @u, 'table', 't1', default, default end catch;;
drop table t1;
