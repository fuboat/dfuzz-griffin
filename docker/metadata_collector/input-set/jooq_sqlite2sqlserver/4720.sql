create table t1 (a TEXT, b TEXT);
insert into t1 values (1, 2), (3, 4), (5, 6);
create table t2 (c TEXT, d TEXT);
insert into t2 values (2, 4), (3, 6);
create table t3 (x TEXT);
insert into t3 values (9);
create view test as select *, 'x' from t1 left outer join (select * from t2, t3) [alias_111951885] on (c = b and x = 9) where c is null;
select * from test;
