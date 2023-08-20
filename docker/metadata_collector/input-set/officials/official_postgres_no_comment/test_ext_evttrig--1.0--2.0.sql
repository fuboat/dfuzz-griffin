

\echo Use "ALTER EXTENSION test_event_trigger UPDATE TO '2.0'" to load this file. \quit


ALTER EVENT TRIGGER table_rewrite_trg DISABLE;
ALTER TABLE t DROP COLUMN id;
