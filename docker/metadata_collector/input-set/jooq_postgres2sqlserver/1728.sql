create table test_dc (id int identity(1, 1) not null, data int, primary key (id));
with generate_series(generate_series) as (select 1 union all select (generate_series + 1) from generate_series where generate_series < 100) insert into test_dc (data) select * from (select generate_series from generate_series) generate_series;
create index test_dc_data on test_dc(data);
drop table test_dc;
