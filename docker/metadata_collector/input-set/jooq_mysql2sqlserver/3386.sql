create table t (a int, b int, c int); create index [t_b_idx] on t(b);;
insert into t values (1, 2, 4);
insert into t values (4, 3, 4);
delete from t;
drop table t;
insert into t1 (c1, c2) values (1, 1);
insert into t1 (c1, c2) values (1, 2);
update t1 set c1 = 1000 where c2 = 2;
drop table t1;
