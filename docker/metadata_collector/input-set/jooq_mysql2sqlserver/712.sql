select * from performance_schema.replication_applier_status_by_coordinator where (service_state = 'YES' or last_error_message = 'ERROR');
