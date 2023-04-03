create table test1 (f1 int, f2 int, f3 int);
create index index1 on test1(f1);
select name from sqlite_master where type <> 'meta' order by name;
select name, sql, tbl_name, type from sqlite_master where name = 'index1';
