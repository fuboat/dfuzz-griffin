insert into t1 values ([set1_v1_å], [set2_v2_ä]);
insert into t1 values ([set1_v1_å], [set2_v2_ä]);
insert into t1 values ([set1_v1_å], [set2_v1_å]);
select c_set_1, format(c_set_1, 'X') from t1;
select c_set_2, format(c_set_2, 'X') from t1;
drop table t1;
