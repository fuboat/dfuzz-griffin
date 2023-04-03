select @@innodb_compression_level;
create table t1 (j varbinary(max)) engine InnoDB row_format compressed key_block_size 1;
insert into t1 values (replicate('abcdefghijklmnopqrstuvwxyz', 200));
