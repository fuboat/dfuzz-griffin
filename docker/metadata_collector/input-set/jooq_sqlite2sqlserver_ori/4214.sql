create table t1 (a int not null, b other, primary key (a));
with s(a, b) as (select 2, 'abcdefghij' union all select (a + 2), b from s where a < 40) insert into t1 select * from s;
