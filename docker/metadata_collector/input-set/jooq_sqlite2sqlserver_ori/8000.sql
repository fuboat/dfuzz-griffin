create table t1 (over other, y int);
insert into t1 values (1, 'a');
insert into t1 values (2, 'b');
insert into t1 values (3, 'c');
insert into t1 values (4, 'd');
insert into t1 values (5, 'e');
select sum(over) over w from t1 window w as (order by y);
select sum(alias.over) over w from t1 alias window w as (order by y);
select sum(over) alias from t1;
