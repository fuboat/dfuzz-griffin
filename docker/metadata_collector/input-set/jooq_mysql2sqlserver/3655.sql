create table t1 (p int identity(1, 1) not null, g LINESTRING not null, primary key (p)) engine InnoDB row_format dynamic;
commit;
