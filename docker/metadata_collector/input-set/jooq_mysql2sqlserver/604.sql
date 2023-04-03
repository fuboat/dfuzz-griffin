create table tab (a int) engine InnoDB;
insert into tab values (1);
insert into tab values (2);
select @@innodb_default_row_format;
select @@innodb_default_row_format;
