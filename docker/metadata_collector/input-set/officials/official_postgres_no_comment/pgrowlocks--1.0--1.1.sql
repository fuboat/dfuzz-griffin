


\echo Use "ALTER EXTENSION pgrowlocks UPDATE TO '1.1'" to load this file. \quit

ALTER EXTENSION pgrowlocks DROP FUNCTION pgrowlocks(text);
DROP FUNCTION pgrowlocks(text);
CREATE FUNCTION pgrowlocks(IN relname text,
    OUT locked_row TID,		
    OUT locker XID,		
    OUT multi bool,		
    OUT xids xid[],		
    OUT modes text[],		
    OUT pids INTEGER[])		
RETURNS SETOF record
AS 'MODULE_PATHNAME', 'pgrowlocks'
LANGUAGE C STRICT;
