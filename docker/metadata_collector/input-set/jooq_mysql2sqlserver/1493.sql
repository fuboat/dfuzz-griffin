begin try declare @u varchar(max) = schema_name(); exec sp_addextendedproperty 'MS_Description', 'MERGE_THRESHOLD=49', 'schema', @u, 'table', 'tab', default, default end try begin catch exec sp_updateextendedproperty 'MS_Description', 'MERGE_THRESHOLD=49', 'schema', @u, 'table', 'tab', default, default end catch;
alter table tab alter column c7 varchar(2048);
