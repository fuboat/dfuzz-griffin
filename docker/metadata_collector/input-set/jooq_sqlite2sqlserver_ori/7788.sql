save transaction abc;
create table t1 (a other, b other);
rollback transaction abc;
commit;
