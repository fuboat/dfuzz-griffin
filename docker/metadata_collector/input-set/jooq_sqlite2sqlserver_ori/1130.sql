create table t1 (a other, b other);
create index x1 on t1(a);
update t1 set a = 0 where 0 <> 0;
commit;
