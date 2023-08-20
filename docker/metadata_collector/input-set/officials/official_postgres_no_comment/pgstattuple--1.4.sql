


\echo Use "CREATE EXTENSION pgstattuple" to load this file. \quit

CREATE FUNCTION pgstattuple(IN relname text,
    OUT table_len BIGINT,		
    OUT tuple_count BIGINT,		
    OUT tuple_len BIGINT,		
    OUT tuple_percent FLOAT8,		
    OUT dead_tuple_count BIGINT,	
    OUT dead_tuple_len BIGINT,		
    OUT dead_tuple_percent FLOAT8,	
    OUT free_space BIGINT,		
    OUT free_percent FLOAT8)		
AS 'MODULE_PATHNAME', 'pgstattuple'
LANGUAGE C STRICT PARALLEL SAFE;

CREATE FUNCTION pgstatindex(IN relname text,
    OUT version INT,
    OUT tree_level INT,
    OUT index_size BIGINT,
    OUT root_block_no BIGINT,
    OUT internal_pages BIGINT,
    OUT leaf_pages BIGINT,
    OUT empty_pages BIGINT,
    OUT deleted_pages BIGINT,
    OUT avg_leaf_density FLOAT8,
    OUT leaf_fragmentation FLOAT8)
AS 'MODULE_PATHNAME', 'pgstatindex'
LANGUAGE C STRICT PARALLEL SAFE;

CREATE FUNCTION pg_relpages(IN relname text)
RETURNS BIGINT
AS 'MODULE_PATHNAME', 'pg_relpages'
LANGUAGE C STRICT PARALLEL SAFE;



CREATE FUNCTION pgstatginindex(IN relname regclass,
    OUT version INT4,
    OUT pending_pages INT4,
    OUT pending_tuples BIGINT)
AS 'MODULE_PATHNAME', 'pgstatginindex'
LANGUAGE C STRICT PARALLEL SAFE;



CREATE FUNCTION pgstattuple(IN reloid regclass,
    OUT table_len BIGINT,		
    OUT tuple_count BIGINT,		
    OUT tuple_len BIGINT,		
    OUT tuple_percent FLOAT8,		
    OUT dead_tuple_count BIGINT,	
    OUT dead_tuple_len BIGINT,		
    OUT dead_tuple_percent FLOAT8,	
    OUT free_space BIGINT,		
    OUT free_percent FLOAT8)		
AS 'MODULE_PATHNAME', 'pgstattuplebyid'
LANGUAGE C STRICT PARALLEL SAFE;

CREATE FUNCTION pgstatindex(IN relname regclass,
    OUT version INT,
    OUT tree_level INT,
    OUT index_size BIGINT,
    OUT root_block_no BIGINT,
    OUT internal_pages BIGINT,
    OUT leaf_pages BIGINT,
    OUT empty_pages BIGINT,
    OUT deleted_pages BIGINT,
    OUT avg_leaf_density FLOAT8,
    OUT leaf_fragmentation FLOAT8)
AS 'MODULE_PATHNAME', 'pgstatindexbyid'
LANGUAGE C STRICT PARALLEL SAFE;

CREATE FUNCTION pg_relpages(IN relname regclass)
RETURNS BIGINT
AS 'MODULE_PATHNAME', 'pg_relpagesbyid'
LANGUAGE C STRICT PARALLEL SAFE;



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
LANGUAGE C STRICT PARALLEL SAFE;
