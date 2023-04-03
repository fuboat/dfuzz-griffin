create table t1 (a other, b other);
create table t3 (e other, f other);
create trigger tr1 on t1 after insert as begin begin insert into t2 values (new.a, new.b); end; end;;
commit;
select type, name, tbl_name, sql from sqlite_master where (type = 'table' and name <> 't1');
