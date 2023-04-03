rollback;
rollback;
create table t2 (a int) engine InnoDB; create index [t2_a_idx] on t2(a);;
insert into t2 values (1);
delete from t2;
insert into t2 values (1);
rollback;
drop table t2;
