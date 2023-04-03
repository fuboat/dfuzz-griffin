create table bug53591 (a text character set utf8 not null) engine InnoDB key_block_size 1;
drop table bug53591;
