


\echo Use "CREATE EXTENSION pgrowlocks" to load this file. \quit

CREATE FUNCTION pgrowlocks(IN relname text,
    OUT locked_row TID,		
    OUT locker XID,		
    OUT multi bool,		
    OUT xids xid[],		
    OUT modes text[],		
    OUT pids INTEGER[])		
RETURNS SETOF record
AS 'MODULE_PATHNAME', 'pgrowlocks'
LANGUAGE C STRICT PARALLEL SAFE;
