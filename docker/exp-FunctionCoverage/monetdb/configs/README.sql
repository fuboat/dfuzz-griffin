SELECT name AS name, 'TABLE' AS type, '' AS parent_name 
FROM sys.tables
WHERE schema_id = (SELECT id FROM sys.schemas WHERE UPPER(name) = 'TEST')

UNION 

SELECT name AS name, 'TRIGGER' AS type, '' AS parent_name 
FROM sys.triggers

UNION

SELECT idxs.name AS name, 'INDEX' AS type, '' AS parent_name 
FROM sys.idxs JOIN sys.tables
ON idxs.table_id = tables.id AND schema_id = (SELECT id FROM sys.schemas WHERE UPPER(name) = 'TEST')

UNION

SELECT columns.name AS name, columns.type AS type, tables.name AS parent_name 
FROM sys.columns JOIN sys.tables
ON columns.table_id = tables.id AND schema_id = (SELECT id FROM sys.schemas WHERE UPPER(name) = 'TEST')
