save transaction _tcl_transaction;
save transaction _tcl_transaction;
insert into t2 select * from t1;
commit;
select a from t1;
