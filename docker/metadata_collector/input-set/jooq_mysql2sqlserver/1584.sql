create table tab5 (col1 int identity(1, 1) not null, col2 varchar(25), col3 varchar(25), primary key (col1)) engine InnoDB;
select @@global.innodb_buffer_pool_dump_pct;
