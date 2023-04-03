create table t0 (c0 int not null, c1 UNIQUE default null, primary key (c0));
insert into t0 (c0) values (1), (2), (3), (4), (5);
select c0 from t0 where c1 is null order by 1;
select c0 from t0 where (c1 is null and c0 in (1, 2, 3, 4, 5));
