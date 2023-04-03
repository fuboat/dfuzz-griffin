create table t1 (x other, y other);
create table t2 (a other, b other);
create table log (c other);
create trigger tr1 on t1 after insert as begin begin insert into log select y from t1, t2; end; end;;
insert into t1 values (1, 2);
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
