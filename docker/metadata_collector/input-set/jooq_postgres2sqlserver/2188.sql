select count(*) from pg_subscription_rel where srsubid in (select oid from pg_subscription where subname = 'tap_sub_schema');
