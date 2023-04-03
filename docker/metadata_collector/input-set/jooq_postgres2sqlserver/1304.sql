create table regress_pg_dump_table_added (col1 int not null, col2 int);
grant select on regress_pg_dump_table_added to regress_dump_test_role;
revoke select on regress_pg_dump_table_added from regress_dump_test_role;
