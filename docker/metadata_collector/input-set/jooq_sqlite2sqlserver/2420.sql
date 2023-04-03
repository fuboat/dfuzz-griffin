create table t1 (a int identity(1, 1) not null, b text, primary key (a));
insert into t1 (b) values ('one');
update sqlite_master set sql = 'CREATE VIRTUAL TABLE sqlite_sequence USING sqlite_dbpage' where name = 'sqlite_sequence';
