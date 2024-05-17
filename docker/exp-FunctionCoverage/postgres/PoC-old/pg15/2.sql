CREATE TYPE foo;
CREATE FUNCTION bar(foo)
   RETURNS cstring
   AS 'int4out'
   LANGUAGE internal STRICT IMMUTABLE;
CREATE FUNCTION box_tbl(cstring) RETURNS foo AS 'boolin'
    LANGUAGE internal IMMUTABLE STRICT;
CREATE TYPE foo(INPUT = box_tbl, OUTPUT = bar);
do $$
declare r foo;
begin
  for r in values (1,2),(3,4),(6,5) loop
    raise notice 'r = %', r;
  end loop;
end$$;
