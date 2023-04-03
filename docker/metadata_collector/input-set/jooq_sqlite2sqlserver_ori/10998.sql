create table t1 (x UNIQUE);
rollback;
save transaction one;
save transaction two;
rollback transaction two;
rollback transaction one;
rollback;
commit;
select count(*) from t1;
