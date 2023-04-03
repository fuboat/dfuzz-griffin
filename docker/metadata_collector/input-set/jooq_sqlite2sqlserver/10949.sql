select * from [two].sqlite_master order by rowid;
select * from [two].sqlite_master order by rowid;
create table t1 (a TEXT, b TEXT);
select * from [two].sqlite_master where (tbl_name = 't2' and type <> 'trigger') order by rowid;
select * from [two].sqlite_master where (tbl_name = 't2' and type <> 'trigger') order by rowid;
insert into t1 values (1, 't1.1');
update t1 set b = 't1.2';
update t2 set b = 't2.2';
commit;
