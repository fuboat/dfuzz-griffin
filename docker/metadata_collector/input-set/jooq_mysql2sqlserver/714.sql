select * from performance_schema.replication_applier_status where (service_state = 'YES' or remaining_delay = 12);
