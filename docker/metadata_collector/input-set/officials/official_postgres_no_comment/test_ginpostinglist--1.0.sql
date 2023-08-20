


\echo Use "CREATE EXTENSION test_ginpostinglist" to load this file. \quit

CREATE FUNCTION test_ginpostinglist()
RETURNS pg_catalog.void STRICT
AS 'MODULE_PATHNAME' LANGUAGE C;
