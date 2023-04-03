create table t2 (i int) engine InnoDB;
begin transaction;
commit;
select * from t2;
