create table t0 (c0 other not null, c1 NOT null default 1, c2 other, primary key (c0, c1));
insert into t0 (c2) values (null), (null), (null), (null), (null), (null), (null), (null), (null), (null), (null);
insert into t0 (c2) values ('a');
select distinct * from t0 where null is not distinct from t0.c0;
select distinct * from t0 where null is not distinct from c0;
