select name from sqlite_master where type <> 'meta';
create table [create] (f1 int);
drop table [create];
select name from [sqlite_master] where type <> 'meta';
create table test1 ([f1 ho] int);
select name [X] from sqlite_master where type <> 'meta';
drop table [TEST1];
select name from [sqlite_master] where type <> 'meta';
create table TEST2 (one text);
