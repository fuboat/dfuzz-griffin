

\echo Use "ALTER EXTENSION test_ext_cine UPDATE TO '1.1'" to load this file. \quit






CREATE COLLATION IF NOT EXISTS ext_cine_coll
  ( LC_COLLATE = "POSIX", LC_CTYPE = "POSIX" );

CREATE MATERIALIZED VIEW IF NOT EXISTS ext_cine_mv AS SELECT 42 AS f1;

CREATE SERVER IF NOT EXISTS ext_cine_srv FOREIGN DATA WRAPPER ext_cine_fdw;

CREATE SCHEMA IF NOT EXISTS ext_cine_schema;

CREATE SEQUENCE IF NOT EXISTS ext_cine_seq;

CREATE TABLE IF NOT EXISTS ext_cine_tab1 (x int);

CREATE TABLE IF NOT EXISTS ext_cine_tab2 AS SELECT 42 AS y;


CREATE TABLE ext_cine_tab3 (z int);
