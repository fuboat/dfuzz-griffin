create schema test_ext;
select extname, nspname, extversion, extrelocatable from pg_extension e, pg_namespace n where (extname like 'test_ext%' and e.extnamespace = n.oid) order by 1;
drop schema test_ext cascade;
create table old_table1 (col1 int identity(1, 1) not null, primary key (col1));
