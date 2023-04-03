SELECT table_name as name, 'TABLE' as type, '' as parentname FROM information_schema.tables WHERE UPPER(table_schema) = 'TTT'

SELECT column_name as name, data_type as type, table_name as parentname FROM information_schema.columns WHERE UPPER(table_schema) = 'TTT'

SELECT indexname as name, 'INDEX' as type, '' as parentname FROM pg_indexes WHERE tablename NOT LIKE 'pg%' AND UPPER(schemaname) = 'TTT'

SELECT viewname as name, 'VIEW' as type, '' as parentname from pg_catalog.pg_views where UPPER(schemaname) = 'TTT'

SELECT t.typname as name, 'TYPE' as type, '' as parentname FROM        pg_type t LEFT JOIN   pg_catalog.pg_namespace n ON n.oid = t.typnamespace WHERE (t.typrelid = 0 OR (SELECT c.relkind = 'c' FROM pg_catalog.pg_class c WHERE c.oid = t.typrelid))  AND     NOT EXISTS(SELECT 1 FROM pg_catalog.pg_type el WHERE el.oid = t.typelem AND el.typarray = t.oid)  AND     UPPER(n.nspname) = 'TTT'

-- after union

SELECT name, type, parentname FROM (SELECT table_name as name, 'TABLE' as type, '' as parentname FROM information_schema.tables WHERE UPPER(table_schema) = 'TTT' UNION SELECT column_name as name, data_type as type, table_name as parentname FROM information_schema.columns WHERE UPPER(table_schema) = 'TTT' UNION SELECT indexname as name, 'INDEX' as type, '' as parentname FROM pg_indexes WHERE tablename NOT LIKE 'pg%' AND UPPER(schemaname) = 'TTT' UNION SELECT viewname as name, 'VIEW' as type, '' as parentname from pg_catalog.pg_views where UPPER(schemaname) = 'TTT' UNION SELECT t.typname as name, 'TYPE' as type, '' as parentname FROM        pg_type t LEFT JOIN   pg_catalog.pg_namespace n ON n.oid = t.typnamespace WHERE (t.typrelid = 0 OR (SELECT c.relkind = 'c' FROM pg_catalog.pg_class c WHERE c.oid = t.typrelid))  AND     NOT EXISTS(SELECT 1 FROM pg_catalog.pg_type el WHERE el.oid = t.typelem AND el.typarray = t.oid)  AND     UPPER(n.nspname) = 'TTT') AS t