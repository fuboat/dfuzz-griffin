


\echo Use "ALTER EXTENSION pgstattuple UPDATE TO '1.3'" to load this file. \quit

CREATE FUNCTION pgstattuple_approx(IN reloid regclass,
    OUT table_len BIGINT,               
    OUT scanned_percent FLOAT8,         
    OUT approx_tuple_count BIGINT,      
    OUT approx_tuple_len BIGINT,        
    OUT approx_tuple_percent FLOAT8,    
    OUT dead_tuple_count BIGINT,        
    OUT dead_tuple_len BIGINT,          
    OUT dead_tuple_percent FLOAT8,      
    OUT approx_free_space BIGINT,       
    OUT approx_free_percent FLOAT8)     
AS 'MODULE_PATHNAME', 'pgstattuple_approx'
LANGUAGE C STRICT;
