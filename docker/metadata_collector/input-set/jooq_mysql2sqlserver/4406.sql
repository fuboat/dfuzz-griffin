create table tab5 (col_1 char(255), col_2 varchar(121), col_3 text, col_4 text, col_5 text, col_6 text, col_7 text, col_8 text, col_9 text, col_10 text, col_11 int identity(1, 1) not null, primary key (col_11)) engine innodb row_format compressed key_block_size 1;
create index idx6 on tab5(col_11);
create table tab6 (col_1 char(255), col_2 varchar(121), col_3 text, col_4 text, col_5 text, col_6 text, col_7 text, col_8 text, col_9 text, col_10 text, col_11 int identity(1, 1) not null, primary key (col_11)) engine innodb row_format compressed key_block_size 1;
create index idx6 on tab6(col_11);
