commit;
create global temporary table t1_tmp (b int);
create global temporary table t2_tmp (a int, new_a int);
insert into t2_tmp values (1, 51), (2, 52), (3, 53);
