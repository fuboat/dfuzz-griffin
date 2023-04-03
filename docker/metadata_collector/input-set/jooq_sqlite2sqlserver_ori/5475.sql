save transaction _tcl_transaction;
save transaction _tcl_transaction;
insert into t2 select * from t1;
commit;
delete from t1;
delete from t2;
