select case when count(*) > 0 then 1 when not (count(*) > 0) then 0 end from pg_init_privs;
grant select on pg_proc to current_user;
