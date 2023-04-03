create table t2 (i int) engine InnoDB;
create index [t1_vcol_datetime_idx] on t1(vcol_datetime);
drop table t1;
update t1 set col_char = 'foo' where pk = 1;
drop table t1;
