create global temporary table t1 (a other, b other);
select * from [temp].sqlite_master where (tbl_name = 't1' and type <> 'trigger') order by rowid;
select * from [temp].sqlite_master where (tbl_name = 't1' and type <> 'trigger') order by rowid;
create trigger r1 on t1 for insert as begin begin select 1; end; end;;
select * from [temp].sqlite_master where (type = 'trigger' and name = 'r1') order by rowid;
select * from [temp].sqlite_master where (type = 'trigger' and name = 'r1') order by rowid;
drop trigger r1;
insert into t1 values (5, 30);
select * from t1;
