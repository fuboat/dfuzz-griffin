select ctid, oprcom from pg_catalog.pg_operator fk where (oprcom <> 0 and not exists (select 1 from pg_catalog.pg_operator pk where pk.oid = fk.oprcom));
select ctid, oprnegate from pg_catalog.pg_operator fk where (oprnegate <> 0 and not exists (select 1 from pg_catalog.pg_operator pk where pk.oid = fk.oprnegate));
select ctid, oprcom from pg_catalog.pg_operator fk where (oprcom <> 0 and not exists (select 1 from pg_catalog.pg_operator pk where pk.oid = fk.oprcom));
select ctid, oprnegate from pg_catalog.pg_operator fk where (oprnegate <> 0 and not exists (select 1 from pg_catalog.pg_operator pk where pk.oid = fk.oprnegate));
