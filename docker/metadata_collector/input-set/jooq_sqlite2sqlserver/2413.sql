select name from sqlite_master where type = 'table';
create table t1 (x int identity(1, 1) not null, y TEXT, primary key (x));
select * from sqlite_sequence;
