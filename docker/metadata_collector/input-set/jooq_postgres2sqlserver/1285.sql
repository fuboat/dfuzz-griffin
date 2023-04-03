select case when pid is not null then 1 else 0 end from pg_stat_subscription where (subname = 'tap_sub2' and relid is null);
