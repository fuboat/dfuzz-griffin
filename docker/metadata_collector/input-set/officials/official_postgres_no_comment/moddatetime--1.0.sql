


\echo Use "CREATE EXTENSION moddatetime" to load this file. \quit

CREATE FUNCTION moddatetime()
RETURNS trigger
AS 'MODULE_PATHNAME'
LANGUAGE C;
