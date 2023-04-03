create table q1 (r int not null, s text, primary key (r));
with d(a, b) as (select 0, '' union all select (a + 1), (cast(b as varchar(max)) + '.') from d where a < 10000) insert into q1 select * from d;
