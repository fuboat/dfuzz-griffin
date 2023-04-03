create table t1 (c1 smallint not null, c2 smallint, primary key (c1));
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('t1')
AND parent_column_id = columnproperty(object_id('t1'), 'c2', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 't1' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + '10' + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' ADD DEFAULT ' + '10' + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
;
insert into t1 (c1) values (1);
select * from t1 order by c1;
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('t1')
AND parent_column_id = columnproperty(object_id('t1'), 'c2', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 't1' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + null + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' ADD DEFAULT ' + null + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
;
select * from t1 order by c1;
drop table t1;
create table t1 (c1 int not null, c2 int, primary key (c1));
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('t1')
AND parent_column_id = columnproperty(object_id('t1'), 'c2', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 't1' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + '10' + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' ADD DEFAULT ' + '10' + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
;
insert into t1 (c1) values (1);
select * from t1 order by c1;
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('t1')
AND parent_column_id = columnproperty(object_id('t1'), 'c2', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 't1' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + null + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' ADD DEFAULT ' + null + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
;
select * from t1 order by c1;
drop table t1;
create table t1 (c1 int not null, c2 int, primary key (c1));
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('t1')
AND parent_column_id = columnproperty(object_id('t1'), 'c2', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 't1' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + '10' + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' ADD DEFAULT ' + '10' + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
;
insert into t1 (c1) values (1);
select * from t1 order by c1;
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('t1')
AND parent_column_id = columnproperty(object_id('t1'), 'c2', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 't1' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + null + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' ADD DEFAULT ' + null + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
;
select * from t1 order by c1;
drop table t1;
create table t1 (c1 int not null, c2 int, primary key (c1));
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('t1')
AND parent_column_id = columnproperty(object_id('t1'), 'c2', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 't1' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + '10' + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' ADD DEFAULT ' + '10' + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
;
insert into t1 (c1) values (1);
select * from t1 order by c1;
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('t1')
AND parent_column_id = columnproperty(object_id('t1'), 'c2', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 't1' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + null + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' ADD DEFAULT ' + null + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
;
select * from t1 order by c1;
drop table t1;
create table t1 (c1 bigint not null, c2 bigint, primary key (c1));
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('t1')
AND parent_column_id = columnproperty(object_id('t1'), 'c2', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 't1' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + '10' + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' ADD DEFAULT ' + '10' + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
;
insert into t1 (c1) values (1);
select * from t1 order by c1;
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('t1')
AND parent_column_id = columnproperty(object_id('t1'), 'c2', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 't1' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + null + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' ADD DEFAULT ' + null + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
;
select * from t1 order by c1;
drop table t1;
create table t1 (c1 real not null, c2 real, primary key (c1));
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('t1')
AND parent_column_id = columnproperty(object_id('t1'), 'c2', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 't1' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + '10' + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' ADD DEFAULT ' + '10' + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
;
insert into t1 (c1) values (1);
select * from t1 order by c1;
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('t1')
AND parent_column_id = columnproperty(object_id('t1'), 'c2', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 't1' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + null + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' ADD DEFAULT ' + null + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
;
select * from t1 order by c1;
drop table t1;
create table t1 (c1 float not null, c2 float, primary key (c1));
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('t1')
AND parent_column_id = columnproperty(object_id('t1'), 'c2', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 't1' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + '10' + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' ADD DEFAULT ' + '10' + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
;
insert into t1 (c1) values (1);
select * from t1 order by c1;
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('t1')
AND parent_column_id = columnproperty(object_id('t1'), 'c2', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 't1' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + null + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' ADD DEFAULT ' + null + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
;
select * from t1 order by c1;
drop table t1;
create table t1 (c1 float not null, c2 float, primary key (c1));
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('t1')
AND parent_column_id = columnproperty(object_id('t1'), 'c2', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 't1' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + '10' + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' ADD DEFAULT ' + '10' + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
;
insert into t1 (c1) values (1);
select * from t1 order by c1;
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('t1')
AND parent_column_id = columnproperty(object_id('t1'), 'c2', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 't1' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + null + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' ADD DEFAULT ' + null + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
;
select * from t1 order by c1;
drop table t1;
create table t1 (c1 decimal not null, c2 decimal, primary key (c1));
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('t1')
AND parent_column_id = columnproperty(object_id('t1'), 'c2', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 't1' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + '10' + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' ADD DEFAULT ' + '10' + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
;
insert into t1 (c1) values (1);
select * from t1 order by c1;
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('t1')
AND parent_column_id = columnproperty(object_id('t1'), 'c2', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 't1' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + null + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' ADD DEFAULT ' + null + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
;
select * from t1 order by c1;
drop table t1;
create table t1 (c1 numeric not null, c2 numeric, primary key (c1));
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('t1')
AND parent_column_id = columnproperty(object_id('t1'), 'c2', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 't1' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + '10' + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' ADD DEFAULT ' + '10' + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
;
insert into t1 (c1) values (1);
select * from t1 order by c1;
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('t1')
AND parent_column_id = columnproperty(object_id('t1'), 'c2', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 't1' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + null + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' ADD DEFAULT ' + null + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
;
select * from t1 order by c1;
drop table t1;
create table t1 (c1 tinyint not null, c2 tinyint, primary key (c1));
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('t1')
AND parent_column_id = columnproperty(object_id('t1'), 'c2', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 't1' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + '10' + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' ADD DEFAULT ' + '10' + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
;
insert into t1 (c1) values (1);
select * from t1 order by c1;
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('t1')
AND parent_column_id = columnproperty(object_id('t1'), 'c2', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 't1' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + null + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' ADD DEFAULT ' + null + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
;
select * from t1 order by c1;
drop table t1;
create table t1 (c1 smallint not null, c2 smallint, primary key (c1));
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('t1')
AND parent_column_id = columnproperty(object_id('t1'), 'c2', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 't1' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + '10' + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' ADD DEFAULT ' + '10' + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
;
insert into t1 (c1) values (1);
select * from t1 order by c1;
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('t1')
AND parent_column_id = columnproperty(object_id('t1'), 'c2', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 't1' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + null + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' ADD DEFAULT ' + null + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
;
select * from t1 order by c1;
drop table t1;
create table t1 (c1 int not null, c2 int, primary key (c1));
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('t1')
AND parent_column_id = columnproperty(object_id('t1'), 'c2', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 't1' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + '10' + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' ADD DEFAULT ' + '10' + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
;
insert into t1 (c1) values (1);
select * from t1 order by c1;
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('t1')
AND parent_column_id = columnproperty(object_id('t1'), 'c2', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 't1' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + null + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' ADD DEFAULT ' + null + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
;
select * from t1 order by c1;
drop table t1;
create table t1 (c1 int not null, c2 int, primary key (c1));
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('t1')
AND parent_column_id = columnproperty(object_id('t1'), 'c2', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 't1' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + '10' + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' ADD DEFAULT ' + '10' + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
;
insert into t1 (c1) values (1);
select * from t1 order by c1;
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('t1')
AND parent_column_id = columnproperty(object_id('t1'), 'c2', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 't1' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + null + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' ADD DEFAULT ' + null + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
;
select * from t1 order by c1;
drop table t1;
create table t1 (c1 int not null, c2 int, primary key (c1));
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('t1')
AND parent_column_id = columnproperty(object_id('t1'), 'c2', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 't1' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + '10' + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' ADD DEFAULT ' + '10' + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
;
insert into t1 (c1) values (1);
select * from t1 order by c1;
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('t1')
AND parent_column_id = columnproperty(object_id('t1'), 'c2', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 't1' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + null + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' ADD DEFAULT ' + null + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
;
select * from t1 order by c1;
drop table t1;
create table t1 (c1 bigint not null, c2 bigint, primary key (c1));
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('t1')
AND parent_column_id = columnproperty(object_id('t1'), 'c2', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 't1' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + '10' + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' ADD DEFAULT ' + '10' + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
;
insert into t1 (c1) values (1);
select * from t1 order by c1;
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('t1')
AND parent_column_id = columnproperty(object_id('t1'), 'c2', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 't1' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + null + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' ADD DEFAULT ' + null + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
;
select * from t1 order by c1;
drop table t1;
create table t1 (c1 real not null, c2 real, primary key (c1));
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('t1')
AND parent_column_id = columnproperty(object_id('t1'), 'c2', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 't1' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + '10' + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' ADD DEFAULT ' + '10' + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
;
insert into t1 (c1) values (1);
select * from t1 order by c1;
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('t1')
AND parent_column_id = columnproperty(object_id('t1'), 'c2', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 't1' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + null + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' ADD DEFAULT ' + null + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
;
select * from t1 order by c1;
drop table t1;
create table t1 (c1 float not null, c2 float, primary key (c1));
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('t1')
AND parent_column_id = columnproperty(object_id('t1'), 'c2', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 't1' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + '10' + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' ADD DEFAULT ' + '10' + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
;
insert into t1 (c1) values (1);
select * from t1 order by c1;
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('t1')
AND parent_column_id = columnproperty(object_id('t1'), 'c2', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 't1' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + null + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' ADD DEFAULT ' + null + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
;
select * from t1 order by c1;
drop table t1;
create table t1 (c1 float not null, c2 float, primary key (c1));
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('t1')
AND parent_column_id = columnproperty(object_id('t1'), 'c2', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 't1' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + '10' + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' ADD DEFAULT ' + '10' + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
;
insert into t1 (c1) values (1);
select * from t1 order by c1;
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('t1')
AND parent_column_id = columnproperty(object_id('t1'), 'c2', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 't1' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + null + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' ADD DEFAULT ' + null + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
;
select * from t1 order by c1;
drop table t1;
create table t1 (c1 decimal not null, c2 decimal, primary key (c1));
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('t1')
AND parent_column_id = columnproperty(object_id('t1'), 'c2', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 't1' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + '10' + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' ADD DEFAULT ' + '10' + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
;
insert into t1 (c1) values (1);
select * from t1 order by c1;
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('t1')
AND parent_column_id = columnproperty(object_id('t1'), 'c2', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 't1' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + null + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' ADD DEFAULT ' + null + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
;
select * from t1 order by c1;
drop table t1;
create table t1 (c1 numeric not null, c2 numeric, primary key (c1));
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('t1')
AND parent_column_id = columnproperty(object_id('t1'), 'c2', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 't1' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + '10' + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' ADD DEFAULT ' + '10' + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
;
insert into t1 (c1) values (1);
select * from t1 order by c1;
DECLARE @constraint NVARCHAR(max);
DECLARE @command NVARCHAR(max);

SELECT @constraint = name
FROM sys.default_constraints
WHERE parent_object_id = object_id('t1')
AND parent_column_id = columnproperty(object_id('t1'), 'c2', 'ColumnId');

IF @constraint IS NOT NULL
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' DROP CONSTRAINT ' + @constraint
  EXECUTE sp_executesql @command

  SET @command = 'ALTER TABLE ' + 't1' + ' ADD CONSTRAINT ' + @constraint + ' DEFAULT ' + null + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
ELSE
BEGIN
  SET @command = 'ALTER TABLE ' + 't1' + ' ADD DEFAULT ' + null + ' FOR ' + 'c2'
  EXECUTE sp_executesql @command
END
;
select * from t1 order by c1;
drop table t1;
