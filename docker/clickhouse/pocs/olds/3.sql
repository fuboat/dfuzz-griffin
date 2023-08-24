CREATE TABLE t1 ( w String ) ENGINE = MergeTree ( ) ORDER BY w ;
CREATE MATERIALIZED VIEW v0 ENGINE = SummingMergeTree ( ) ORDER BY ( w ) POPULATE AS SELECT w FROM t1 ;
INSERT INTO v0 SELECT ( 'x' / 1 ) , BIT_XOR ( 1 ) , AVG ( 1 ) FROM v0 ( 1 , 1 , 1 ) , x ;