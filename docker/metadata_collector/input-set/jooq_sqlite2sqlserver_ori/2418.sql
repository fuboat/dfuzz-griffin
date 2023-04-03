create table t1 (a int identity(1, 1) not null, b text, primary key (a));
insert into t1 (b) values ('one');
update sqlite_master set sql = replace(sql, 'sqlite_', 'x_'), name = 'x_sequence', tbl_name = 'x_sequence' where name = 'sqlite_sequence';
