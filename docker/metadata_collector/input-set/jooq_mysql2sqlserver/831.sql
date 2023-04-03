select @@innodb_file_per_table;
create table tab0 (c1 int, c2 varbinary(max)) engine InnoDB row_format dynamic;
drop table tab0;
select @@innodb_strict_mode;
create table tab1 (c1 int) engine InnoDB row_format compressed;
drop table tab1;
