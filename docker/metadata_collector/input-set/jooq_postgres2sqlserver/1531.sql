select c.relname, r.rolname from pg_class c join pg_roles r on r.oid = c.relowner where relname like 'testtab_' order by 1;
