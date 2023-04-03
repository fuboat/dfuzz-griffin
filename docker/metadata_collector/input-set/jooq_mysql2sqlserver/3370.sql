create table t (a int);
begin try declare @u varchar(max) = schema_name(); exec sp_addextendedproperty 'MS_Description', '', 'schema', @u, 'table', 't', default, default end try begin catch exec sp_updateextendedproperty 'MS_Description', '', 'schema', @u, 'table', 't', default, default end catch;
insert into t (a) values (1);
begin try declare @u varchar(max) = schema_name(); exec sp_addextendedproperty 'MS_Description', '', 'schema', @u, 'table', 't', default, default end try begin catch exec sp_updateextendedproperty 'MS_Description', '', 'schema', @u, 'table', 't', default, default end catch;
insert into t (a) values (2);
begin try declare @u varchar(max) = schema_name(); exec sp_addextendedproperty 'MS_Description', '', 'schema', @u, 'table', 't', default, default end try begin catch exec sp_updateextendedproperty 'MS_Description', '', 'schema', @u, 'table', 't', default, default end catch;
insert into t (a) values (3);
drop table t;
