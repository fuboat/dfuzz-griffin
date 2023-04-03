select * from pg_depend d1 where (refclassid = 0 or refobjid = 0 or classid = 0 or objid = 0 or deptype not in ('a', 'e', 'i', 'n', 'x', 'P', 'S'));
select * from pg_shdepend d1 where (refclassid = 0 or refobjid = 0 or classid = 0 or objid = 0 or deptype not in ('a', 'o', 'r', 't'));
select relname, attname, cast(atttypid as regtype) from pg_class c join pg_attribute a on c.oid = attrelid where (c.oid < 16384 and reltoastrelid = 0 and relkind = 'r' and attstorage <> 'p') order by 1, 2;
select relname from pg_class where (relnamespace = cast('pg_catalog' as regnamespace) and relkind = 'r' and pg_class.oid not in (select indrelid from pg_index where indisprimary = 1)) order by 1;
select relname from pg_class c join pg_index i on c.oid = i.indexrelid where (relnamespace = cast('pg_catalog' as regnamespace) and relkind = 'i' and i.indisunique = 1 and c.oid not in (select conindid from pg_constraint)) order by 1;
