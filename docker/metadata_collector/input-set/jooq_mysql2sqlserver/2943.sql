create table t1 (pk int not null, primary key (pk)) engine InnoDB row_format compressed;
insert into t1 values (1), (2);
commit;
select * from t1;
drop table t1;
