select gid from pg_prepared_xacts;
rollback;
select c.relchecks, c.relkind, c.relhasindex, c.relhasrules, c.relhastriggers, c.relrowsecurity, c.relforcerowsecurity, 0 relhasoids, c.relispartition, '', c.reltablespace, case when c.reloftype = 0 then '' else cast(cast(c.reloftype as pg_catalog.regtype) as pg_catalog.text) end, c.relpersistence, c.relreplident, am.amname from pg_catalog.pg_class c left outer join pg_catalog.pg_class tc on c.reltoastrelid = tc.oid left outer join pg_catalog.pg_am am on c.relam = am.oid where c.oid = '24296';
select cast(c.oid as pg_catalog.regclass) from pg_catalog.pg_class c, pg_catalog.pg_inherits i where (c.oid = i.inhparent and i.inhrelid = '24296' and c.relkind <> 'p' and c.relkind <> 'I') order by inhseqno;
select gid from pg_prepared_xacts;
select gid from pg_prepared_xacts;
