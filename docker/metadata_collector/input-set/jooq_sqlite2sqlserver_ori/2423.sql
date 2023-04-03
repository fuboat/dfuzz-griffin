create table t1 (a int identity(1, 1) not null, b text, primary key (a));
insert into t1 (b) values ('one');
create table fake (name text not null, seq other, primary key (name));
select rootpage from sqlite_master where name = 'sqlite_sequence';
select rootpage from sqlite_master where name = 'fake';
