create table log (l TEXT);
create table c1 (u TEXT, v TEXT, w TEXT);
create trigger tr1 on c1 after insert as begin begin insert into log values (new.w); end; end;;
select * from [temp].sqlite_temp_master order by rowid;
select * from [temp].sqlite_temp_master order by rowid;
