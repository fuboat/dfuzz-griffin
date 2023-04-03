save transaction abc;
create table t1 (a TEXT, b TEXT);
rollback transaction abc;
commit;
