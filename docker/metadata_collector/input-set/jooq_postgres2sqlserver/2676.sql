create table t_009_tbl2 (id int, msg text);
save transaction s1;
insert into t_009_tbl2 values (27, 'issued to paris');
