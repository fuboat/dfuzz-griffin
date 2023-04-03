select relname, n_tup_ins, n_tup_upd, n_tup_del, n_live_tup, n_dead_tup from pg_stat_user_tables where relname like 'trunc_stats_test%' order by relname;
with generate_series(generate_series) as (select 1 union all select (generate_series + 1) from generate_series where generate_series < 235) insert into brin_hot select *, 0 from (select generate_series from generate_series) generate_series;
create index val_brin on brin_hot(val);
update brin_hot set val = -3 where id = 42;
