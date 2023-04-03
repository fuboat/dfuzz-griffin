create table t1 (x TEXT);
create table t2 (y TEXT);
create trigger tr on t1 for update as begin begin delete from t2; end; end;;
update t1 set x = 'hello world' where rowid = 1;
