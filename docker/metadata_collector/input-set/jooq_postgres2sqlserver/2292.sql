create schema testns;
select nspname, rolname from pg_namespace, pg_roles where (pg_namespace.nspname = 'testns' and pg_namespace.nspowner = pg_roles.oid);
select nspname, rolname from pg_namespace, pg_roles where (pg_namespace.nspname = 'testns' and pg_namespace.nspowner = pg_roles.oid);
drop schema testns cascade;
