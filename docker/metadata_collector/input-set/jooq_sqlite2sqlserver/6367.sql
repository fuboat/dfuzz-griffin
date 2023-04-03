create table t1 (a TEXT, b TEXT);
create table t3 (e TEXT, f TEXT);
create trigger tr1 on t1 after insert as begin begin insert into t2 values (new.a, new.b); end; end;;
commit;
select type, name, tbl_name, sql from sqlite_master where (type = 'table' and name <> 't1');
