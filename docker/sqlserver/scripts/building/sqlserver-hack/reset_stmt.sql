CREATE LOGIN [user1] WITH PASSWORD=N'p@55w0rd';
CREATE USER [user1] FOR LOGIN [user1] WITH DEFAULT_SCHEMA=[user1];
EXEC sp_addrolemember N'db_owner ', N'user1';
GRANT CONNECT TO [user1];
CREATE SCHEMA [user1] AUTHORIZATION [user1];
EXECUTE AS user = 'user1';

-- CREATE ROLE [Developer_Role] AUTHORIZATION [dbo]
-- GRANT ALTER ON SCHEMA::[user1] TO [Developer_Role]
-- GRANT CONTROL ON SCHEMA::[user1] TO [Developer_Role]

-- EXEC sp_addrolemember N'Developer_Role ', N'user1'
-- grant alter any SCHEMA to [user1]

-- -- ????????
-- alter schema fuck transfer user1

-- DECLARE @username VARCHAR(50); SET @username = 'user1';
-- DECLARE @sql NVARCHAR(MAX) = '';
-- SELECT @sql = @sql + 'DROP ' + 
--   CASE WHEN o.type = 'U' THEN 'TABLE ' 
--        WHEN o.type = 'V' THEN 'VIEW ' 
--        WHEN o.type = 'P' THEN 'PROCEDURE ' 
--        WHEN o.type = 'FN' THEN 'FUNCTION ' 
--        WHEN o.type = 'TR' THEN 'TRIGGER ' 
--        WHEN o.type = 'IF' THEN 'FUNCTION ' 
--   END + 
--   QUOTENAME(schema_name(o.schema_id)) + '.' + QUOTENAME(o.name) + '; '
-- FROM sys.objects o
-- WHERE o.principal_id = USER_ID(@username)
-- SELECT @sql

-------------- reset??

CREATE LOGIN [user1] WITH PASSWORD=N'p@55w0rd'; 
CREATE USER [user1] FOR LOGIN [user1] WITH DEFAULT_SCHEMA=[user1]; 
EXEC sp_addrolemember N'db_owner ', N'user1'; 
GRANT CONNECT TO [user1]; 
CREATE SCHEMA [user1] AUTHORIZATION [user1]; 
EXECUTE AS user = 'user1';

--------------- reset auto ...
---------------
create database test;
use test;

-- some times reset database.

DECLARE @RandomValue FLOAT = RAND(); IF @RandomValue <= 0.05 BEGIN use [master]; alter database test set SINGLE_USER WITH ROLLBACK IMMEDIATE; drop database test; create database test; END

create table dbo.resetUserId(pk INT primary key, id INT);

INSERT INTO dbo.resetUserId VALUES (0, 0);

UPDATE dbo.resetUserId SET id = id + 1;

declare @sql1 NVARCHAR(MAX); 
declare @sql2 NVARCHAR(MAX);
declare @sql3 NVARCHAR(MAX);
declare @userid VARCHAR(10);
SELECT @userid = 'user' + CAST(id AS VARCHAR(10)) FROM dbo.resetUserId;
set @sql1 = 'CREATE LOGIN [' + @userid + '] WITH PASSWORD=N''p@55w0rd''; CREATE USER [' + @userid + '] FOR LOGIN [' + @userid + '] WITH DEFAULT_SCHEMA=[' + @userid + ']; EXEC sp_addrolemember N''db_owner '', N''' + @userid + '''; GRANT CONNECT TO [' + @userid + ']; '; 
SELECT @sql1; 
EXEC(@sql1); 
set @sql2 = 'CREATE SCHEMA [' + @userid + '] AUTHORIZATION [' + @userid + ']'; 
EXEC(@sql2);
EXECUTE AS user = @userid;

--------------- ResetStmtWithCheck
create table dbo.resetUserId(pk INT primary key, id INT) * INSERT INTO dbo.resetUserId VALUES (0, 0) * UPDATE dbo.resetUserId SET id = id + 1 % declare @sql1 NVARCHAR(MAX); declare @sql2 NVARCHAR(MAX); declare @sql3 NVARCHAR(MAX); declare @userid VARCHAR(10); SELECT @userid = 'user' + CAST(id AS VARCHAR(10)) FROM dbo.resetUserId; set @sql1 = 'CREATE LOGIN [' + @userid + '] WITH PASSWORD=N''p@55w0rd''; CREATE USER [' + @userid + '] FOR LOGIN [' + @userid + '] WITH DEFAULT_SCHEMA=[' + @userid + ']; EXEC sp_addrolemember N''db_owner '', N''' + @userid + '''; GRANT CONNECT TO [' + @userid + ']; '; SELECT @sql1; EXEC(@sql1); set @sql2 = 'CREATE SCHEMA [' + @userid + '] AUTHORIZATION [' + @userid + ']'; EXEC(@sql2); EXECUTE AS user = @userid; %

-- --------------- reset auto version 2...
-- ---------------
-- create table dbo.resetUserId(pk INT primary key, id INT);

-- INSERT INTO dbo.resetUserId VALUES (0, 0);

-- UPDATE dbo.resetUserId SET id = id + 1;
-- declare @sql1 NVARCHAR(MAX); 
-- declare @sql2 NVARCHAR(MAX);
-- declare @sql3 NVARCHAR(MAX);
-- declare @userid VARCHAR(10);
-- SELECT @userid = 'user' + CAST(id AS VARCHAR(10)) FROM dbo.resetUserId;
-- CREATE LOGIN @userid WITH PASSWORD=N'p@55w0rd'; 
-- CREATE USER @userid FOR LOGIN @userid WITH DEFAULT_SCHEMA=@userid; 
-- EXEC sp_addrolemember N'db_owner ', @userid; 
-- GRANT CONNECT TO @userid; 
-- set @sql2 = 'CREATE SCHEMA [' + @userid + '] AUTHORIZATION [' + @userid + ']'; 
-- EXEC(@sql2);
-- EXECUTE AS user = @userid;

-- --------------- ResetStmtWithCheck version 2
-- create table dbo.resetUserId(pk INT primary key, id INT) * INSERT INTO dbo.resetUserId VALUES (0, 0) * UPDATE dbo.resetUserId SET id = id + 1 % declare @sql1 NVARCHAR(MAX); declare @sql2 NVARCHAR(MAX); declare @sql3 NVARCHAR(MAX); declare @userid VARCHAR(10); SELECT @userid = 'user' + CAST(id AS VARCHAR(10)) FROM dbo.resetUserId; set @sql1 = 'CREATE LOGIN [' + @userid + '] WITH PASSWORD=N''p@55w0rd''; CREATE USER [' + @userid + '] FOR LOGIN [' + @userid + '] WITH DEFAULT_SCHEMA=[' + @userid + ']; EXEC sp_addrolemember N''db_owner '', N''' + @userid + '''; GRANT CONNECT TO [' + @userid + ']; '; SELECT @sql1; EXEC(@sql1); set @sql2 = 'CREATE SCHEMA [' + @userid + '] AUTHORIZATION [' + @userid + ']'; EXEC(@sql2); EXECUTE AS user = @userid; %

