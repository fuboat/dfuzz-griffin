create table t1 (a other, b other, c other);
insert into t1 (rowid, a, b, c) values (52, 'abc', 'xyz', '123');
create index t1abc on t1(a, b, c);
select rootpage from sqlite_master where name = 't1abc';
