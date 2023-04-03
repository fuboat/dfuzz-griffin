select * from information_schema.schema_privileges where grantee like '''testuser%''' order by grantee, table_schema, privilege_type;
