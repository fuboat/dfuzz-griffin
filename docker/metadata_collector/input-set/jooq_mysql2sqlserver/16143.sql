select cached.n_cached_pages n_cached_pages from information_schema.innodb_cached_indexes cached, information_schema.innodb_indexes indexes, information_schema.innodb_tables tables where (cached.index_id = indexes.index_id and cached.space_id = indexes.space and indexes.table_id = tables.table_id and tables.name like '%pct_cached_evict');
select @@innodb_buffer_pool_size;
select round((10485760 * 2.0), 0);
select round((20971520 / 1024), 0);
select cached.n_cached_pages n_cached_pages from information_schema.innodb_cached_indexes cached, information_schema.innodb_indexes indexes, information_schema.innodb_tables tables where (cached.index_id = indexes.index_id and cached.space_id = indexes.space and indexes.table_id = tables.table_id and tables.name like '%pct_cached_evict');
