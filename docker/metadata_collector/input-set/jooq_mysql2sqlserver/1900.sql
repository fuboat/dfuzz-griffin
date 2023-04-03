create table t1 (a int not null, b int, c int, primary key (a)) engine innodb; create index [t1_b_idx] on t1(b); create index [t1_c_idx] on t1(c);;
commit;
select count(1) from t1;
select count(1) from t1 where a between 5 and 100;
select count(1) from t1 where b between 5 and 256;
select count(1) from t1 where c between 7 and 787;
drop table t1;
