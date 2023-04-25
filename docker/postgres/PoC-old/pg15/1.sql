CREATE FUNCTION bt_name_heap(cstring)
   RETURNS committs_test
   AS 'textin'
   LANGUAGE internal STRICT IMMUTABLE;
CREATE FUNCTION random(committs_test)
   RETURNS cstring
   AS 'textout'
   LANGUAGE internal STRICT IMMUTABLE;
CREATE TYPE committs_test (
   internallength = 4,
   input = bt_name_heap,
   output = random,
   alignment = int4,
   default = 42,
   passedbyvalue
);
CREATE TABLE seqno (bt_txt_heap committs_test, bt_f8_heap committs_test);
INSERT INTO seqno DEFAULT VALUES;
CREATE TYPE committs_test (
	"Internallength" = 4,
	"Input" = bt_name_heap,
	"Output" = random,
	"Alignment" = int4,
	"Default" = 42,
	"Passedbyvalue"
);
CREATE TYPE bt_name_index AS (f1 committs_test, f2 committs_test);
CREATE FUNCTION get_default_test() RETURNS SETOF bt_name_index AS '
  SELECT * FROM seqno;
' LANGUAGE SQL;
SELECT * FROM get_default_test();