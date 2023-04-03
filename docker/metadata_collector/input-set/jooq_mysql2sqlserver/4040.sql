create table t1 (a int, b int);
insert into t1 values (1, 2), (4, 6), (9, 7), (1, 1), (2, 5), (7, 8);
drop table t1;
select * from (select (1 + 1), 2, 'abc') t;
with cte as (select (1 + 1), 2, 'abc') select * from cte;
select (1 + 1), 2, 'abc' union select (3 + 4), 3, 'abc';
create view v1 as select (1 + 1), 2, 'abc';
select * from v1;
drop view v1;
