create global temporary table t1 (f1 char(200), f2 char(200)) engine InnoDB;
create global temporary table t2 (f1 char(100), f2 char(200), f3 char(200)) engine InnoDB;
select count(*) from t1;
select count(*) from t2;
