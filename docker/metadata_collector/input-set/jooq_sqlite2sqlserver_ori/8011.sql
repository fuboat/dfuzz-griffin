create table t1 (following other, over int);
insert into t1 values (1, 'a');
insert into t1 values (2, 'b');
insert into t1 values (3, 'c');
insert into t1 values (4, 'd');
insert into t1 values (5, 'e');
select sum(following) over w from t1 window w as (order by over);
select sum(over.following) over w from t1 over window w as (order by over);
select sum(following) over FROM t1;
