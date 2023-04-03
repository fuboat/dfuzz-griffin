with generate_series(generate_series) as (select 1 union all select (generate_series + 1) from generate_series where generate_series < 1000000) insert into t (id) select x from (select * from (select generate_series from generate_series) generate_series) a (x);
alter table t add primary key (id);
drop table t;
