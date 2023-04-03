create table t1 (a other, b other);
insert into t1 values ('name1', 'This is a test');
insert into t1 values ('name2', 'xyz');
create table t2 (x other, y other);
insert into t2 select a, case b when 'xyz' then null else b end from t1;
select x, y from t2 order by x;
delete from t2;
insert into t2 select a, coalesce(b, a) from t1;
select x, case when y between 'xy' and 'xz' then 1 when not (y between 'xy' and 'xz') then 0 end from t2 order by x;
