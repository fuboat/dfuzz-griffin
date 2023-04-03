-- get all columns.

SELECT p.name as name, "TEXT" as type, m.name as parent_name
FROM sqlite_master AS m
JOIN pragma_table_info(m.name) AS p
WHERE m.type='table'
ORDER BY m.name, p.cid;

SELECT p.name as name, "TEXT" as type, m.name as parent_name FROM sqlite_master AS m JOIN pragma_table_info(m.name) AS p WHERE m.type='table' union select name, type, "" as parent_name from sqlite_master where name not like 'sqlite_%' union all select name, type, "" as parent_name from sqlite_temp_master where name not like 'sqlite_%'
