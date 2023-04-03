select @@innodb_buffer_pool_size;
create or alter view view0 as select 1 union all select 1;
drop view view0;
