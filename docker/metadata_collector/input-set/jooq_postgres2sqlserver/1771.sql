select case when count(1) = 0 then 1 when not (count(1) = 0) then 0 end from pg_subscription_rel where srsubstate not in ('r', 's');
