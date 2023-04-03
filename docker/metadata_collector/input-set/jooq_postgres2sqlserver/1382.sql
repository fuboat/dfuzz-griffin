select case when srsubstate = 'd' then 1 when not (srsubstate = 'd') then 0 end from pg_subscription_rel;
