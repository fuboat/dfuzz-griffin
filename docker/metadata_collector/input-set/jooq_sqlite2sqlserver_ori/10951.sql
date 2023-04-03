select * from [three].sqlite_master order by rowid;
select * from [three].sqlite_master order by rowid;
create table three.t3 (a other, b other);
select * from [three].sqlite_master where (tbl_name = 't3' and type <> 'trigger') order by rowid;
select * from [three].sqlite_master where (tbl_name = 't3' and type <> 'trigger') order by rowid;
insert into t3 values (1, 't3.1');
update t3 set b = 't3.3';
commit;
