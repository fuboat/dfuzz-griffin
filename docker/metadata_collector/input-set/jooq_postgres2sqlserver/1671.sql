create table t_009_tbl5 (id int, msg text);
save transaction s1;
insert into t_009_tbl5 values (30, 'issued to paris');
create table t_009_tbl6 (id int, msg text);
save transaction s1;
insert into t_009_tbl6 values (31, 'issued to paris');
