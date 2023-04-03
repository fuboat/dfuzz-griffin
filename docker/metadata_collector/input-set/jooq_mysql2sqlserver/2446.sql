create table t1 (col_int_key int) engine InnoDB; create index [t1_col_int_key_idx] on t1(col_int_key);;
insert into t1 values (6);
select col_int_key from t1;
