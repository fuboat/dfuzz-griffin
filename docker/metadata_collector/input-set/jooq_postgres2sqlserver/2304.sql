select top 0 * from pg_largeobject;
revoke delete on datdba_only from pg_database_owner;
select * from information_schema.enabled_roles order by ((role_name) collate C);
select * from information_schema.applicable_roles order by ((role_name) collate C);
select * from information_schema.enabled_roles;
rollback;
