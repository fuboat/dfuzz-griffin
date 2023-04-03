create table t1 (a other, b other);
create trigger tr1 on t1 after insert as begin begin select sum(b) over w from t1 window w as (order by a); end; end;;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
select sql from sqlite_master where name = 'tr1';
insert into t1 values (1, 2);
