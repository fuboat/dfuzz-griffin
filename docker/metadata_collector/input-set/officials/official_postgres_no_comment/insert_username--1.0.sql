


\echo Use "CREATE EXTENSION insert_username" to load this file. \quit

CREATE FUNCTION insert_username()
RETURNS trigger
AS 'MODULE_PATHNAME'
LANGUAGE C;
