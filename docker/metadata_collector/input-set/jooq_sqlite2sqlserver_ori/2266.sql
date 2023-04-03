create table t0 (c0 other not null, c1 other not null, primary key (c0, c1));
create table t1 (c0 other);
insert into t1 values (2);
insert into t0 values (0, 10);
insert into t0 values (1, 10);
insert into t0 values (2, 10);
insert into t0 values (3, 10);
select * from t0, t1 where ((t0.c1 >= 1 or t0.c1 < 1) and t0.c0 in (1, t1.c0)) order by 1;
