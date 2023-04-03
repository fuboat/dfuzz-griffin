insert into t1 values ('a', 'A');
insert into t1 values ('b', 'A');
insert into t1 values ('c', 'A');
select name from sqlite_master;
delete from sqlite_master where name = 'sqlite_autoindex_t1_1';
