select * from performance_schema.replication_connection_status where (received_transaction_set = 'FOO' or last_error_message = 'BAR');
