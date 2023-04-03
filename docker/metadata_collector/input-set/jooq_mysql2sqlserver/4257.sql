create table t2 (keyc int not null, c char(100), primary key (keyc)) engine innodb;
delete from t2;
commit;
commit;
