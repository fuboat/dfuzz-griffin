


\echo Use "ALTER EXTENSION pg_buffercache UPDATE TO '1.3'" to load this file. \quit

GRANT EXECUTE ON FUNCTION pg_buffercache_pages() TO pg_monitor;
GRANT SELECT ON pg_buffercache TO pg_monitor;
