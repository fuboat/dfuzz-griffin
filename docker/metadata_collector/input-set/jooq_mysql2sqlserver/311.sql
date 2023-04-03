create table t1 (c text, f2 int not null, f3 int, primary key (f2), unique (f3)) engine InnoDB row_format compressed key_block_size 4;
update t1 set c = replicate('a b ', 4096);
