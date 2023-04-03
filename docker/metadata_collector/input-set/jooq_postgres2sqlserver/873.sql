create table t_009_tbl3 (id int, msg text);
save transaction s1;
insert into t_009_tbl3 values (28, 'issued to paris');
create table t_009_tbl4 (id int, msg text);
save transaction s1;
insert into t_009_tbl4 values (29, 'issued to paris');
