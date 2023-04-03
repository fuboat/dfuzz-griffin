create table t1 (a other, b other);
insert into t1 values (4, 'a');
insert into t1 values (6, 'b');
insert into t1 values (1, 'c');
insert into t1 values (5, 'd');
insert into t1 values (2, 'e');
insert into t1 values (3, 'f');
select sum(a) over (order by b rows between 1 preceding and current row) from t1;
select sum(a) from t1;
