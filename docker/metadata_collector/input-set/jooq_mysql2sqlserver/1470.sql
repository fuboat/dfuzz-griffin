create table t1 (a int not null, primary key (a)) engine InnoDB row_format redundant;
create table imp_t1 (a int not null, primary key (a)) engine InnoDB row_format dynamic;
