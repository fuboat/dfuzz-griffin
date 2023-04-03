create table test1 (one varchar(10), two text);
select sql from sqlite_master where type <> 'meta';
select name, tbl_name, type from sqlite_master where type <> 'meta';
