select database_name, table_name, index_name, compress_ops, compress_ops_ok, uncompress_ops from information_schema.innodb_cmp_per_index order by 1, 2, 3;
select * from information_schema.innodb_cmp_per_index;
select database_name, table_name, index_name, compress_ops, compress_ops_ok, uncompress_ops from information_schema.innodb_cmp_per_index order by 1, 2, 3;
