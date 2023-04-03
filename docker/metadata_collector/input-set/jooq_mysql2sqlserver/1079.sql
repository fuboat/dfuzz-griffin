create table t1 (f1 int identity(1, 1) not null, f2 int, primary key (f1)) engine InnoDB;
commit;
select count(distinct f1) from t1;
