select * from performance_schema.setup_instruments where (name = 'wait/synch/mutex/sql/LOCK_thd_list' and enabled = 'no' and timed = 'no');
select * from performance_schema.setup_instruments where (name in ('wait/synch/mutex/sql/LOG_INFO::lock', 'wait/synch/mutex/sql/THD::LOCK_thd_list') and enabled = 'yes' and timed = 'yes') order by name;
select * from performance_schema.setup_instruments where (name = 'wait/synch/mutex/sql/hash_filo::lock' and enabled = 'no' and timed = 'no') order by name;
