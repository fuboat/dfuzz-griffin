create table t1 (x other, y other, unique (x, y));
commit;
update t1 set x = (x + 10000);
save transaction tr;
update t1 set x = (x + 10000);
rollback transaction tr;
begin if 1 = 0 select 1; end;;
