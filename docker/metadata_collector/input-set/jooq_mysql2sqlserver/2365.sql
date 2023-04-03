create table t1 (pk int, a int, b int, c varchar(16), sum as (a + b), sub as substring(c, 1, 4)) engine innodb; create index k1 on t1(sum); create index k2 on t1(sub);;
insert into t1 (pk, a, b, c) values (1, 11, 12, 'oneone'), (2, 21, 22, 'twotwo');
select * from t1;
drop table t1;
