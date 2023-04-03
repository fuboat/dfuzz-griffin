create table t1 (a TEXT, b TEXT, c TEXT);
create index i1 on t1(b);
insert into t1 values ('a', 'b', 'c');
select rootpage from sqlite_master where name = 't1';
