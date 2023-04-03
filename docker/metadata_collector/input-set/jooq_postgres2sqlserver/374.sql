create table event_trigger_fire1 (a int);
create table event_trigger_fire2 (a int);
create table event_trigger_fire3 (a int);
create table event_trigger_fire4 (a int);
create table event_trigger_fire5 (a int);
begin try declare @u varchar(max) = schema_name(); exec sp_addextendedproperty 'MS_Description', 'here is a comment', 'schema', @u, 'table', 'event_trigger_fire1', default, default end try begin catch exec sp_updateextendedproperty 'MS_Description', 'here is a comment', 'schema', @u, 'table', 'event_trigger_fire1', default, default end catch;
drop table event_trigger_fire1;
create schema schema_one;
create schema schema_two;
create schema audit_tbls;
create table schema_one.table_one (a int);
create table schema_one.[table two] (a int);
create table schema_one.table_three (a int);
create table audit_tbls.schema_one_table_two (the_value text);
create table schema_two.table_two (a int);
create table schema_two.table_three (a int, b text);
create table audit_tbls.schema_two_table_three (the_value text);
create table undroppable_objs (object_type text, object_identity text);
insert into undroppable_objs values ('table', 'schema_one.table_three'), ('table', 'audit_tbls.schema_two_table_three');
create table dropped_objects (type text, schema text, object text);
alter table schema_one.table_one drop column a;
delete from undroppable_objs where object_identity = 'audit_tbls.schema_two_table_three';
delete from undroppable_objs where object_identity = 'schema_one.table_three';
select * from dropped_objects where (schema is null or schema <> 'pg_toast');
select * from dropped_objects where type = 'schema';
create schema evttrig;
create table one (col_a int identity(1, 1) not null, col_b text default 'forty two', col_c int identity(1, 1) not null, primary key (col_a));
create index one_idx on one(col_b);
create table two (col_c int default 42, check (col_c > 0), foreign key (col_c) references one);
create table id (col_d int identity(1, 1) not null);
alter table evttrig.two drop column col_c;
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('evttrig.one')
AND parent_column_id = columnproperty(object_id('evttrig.one'), 'col_b', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 'evttrig.one' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 'evttrig.one' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + null + ' FOR ' + 'col_b'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 'evttrig.one' + ' ADD DEFAULT ' + null + ' FOR ' + 'col_b'
  EXECUTE sp_executesql @command
END
;
alter table evttrig.one drop constraint one_pkey;
alter table evttrig.one drop column col_c;
alter table evttrig.id alter column col_d bigint;
drop index one_idx;
drop schema evttrig cascade;
drop table a_temp_tbl;
create table rewriteme (id int identity(1, 1) not null, foo float, bar datetimeoffset, primary key (id));
with t(t) as (select 1 union all select (t + 1) from t where t < 500) insert into rewriteme select (x * 1.001) from (select t from t) t (x);
alter table rewriteme alter column foo numeric;
alter table rewriteme add baz int default 0;
alter table rewriteme alter column foo numeric(12, 4);
alter table rewriteme alter column bar datetime2;
alter table rewriteme alter column bar datetimeoffset;
alter table rewriteme alter column bar datetime2;
rollback;
create table rewritemetoo3 (a rewritetype);
drop table rewriteme;
create table event_trigger_test (a int, b text);
