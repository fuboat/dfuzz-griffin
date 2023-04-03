create table t1 (x other);
create table t2 (y other);
create trigger tr on t1 for update as begin begin delete from t2; end; end;;
update t1 set x = 'hello world' where rowid = 1;
