create table test_pg_dump_t1 (c1 int, junk text);
alter table test_pg_dump_t1 drop column junk;
create view test_pg_dump_v1 as select * from test_pg_dump_t1;
create schema test_pg_dump_s1;
create type test_pg_dump_e1 as enum ('abc', 'def');
grant select on test_pg_dump_v1 to regress_dump_test_role;
grant select on ft1 to regress_dump_test_role;
grant update on test_pg_dump_mv1 to regress_dump_test_role;
revoke select on test_pg_dump_v1 from regress_dump_test_role;
