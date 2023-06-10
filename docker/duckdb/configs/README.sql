(SELECT viewname AS name, 'VIEW' AS type, '' AS parentname
FROM pg_catalog.pg_views
WHERE schemaname NOT IN ('pg_catalog', 'information_schema') AND
viewname NOT LIKE 'duckdb%' AND
viewname NOT LIKE 'sqlite%' AND
viewname NOT LIKE 'pragma%'
ORDER BY schemaname, viewname)
UNION ALL
(SELECT indexname AS name, 'INDEX' AS type, '' AS parentname
FROM pg_indexes
WHERE tablename NOT LIKE 'pg%')
UNION ALL
(SELECT sequencename AS name, 'SEQUENCE' AS type, '' AS parentname
FROM pg_catalog.pg_sequences)
UNION ALL
(SELECT column_name AS name, data_type AS type, table_name AS parentname
FROM INFORMATION_SCHEMA.COLUMNS)
UNION ALL
(SELECT table_name AS name, 'TABLE' AS type, '' AS parentname
FROM INFORMATION_SCHEMA.TABLES)
