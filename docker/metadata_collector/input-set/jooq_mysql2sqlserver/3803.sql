select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end [Expect 1] from performance_schema.socket_instances where (EVENT_NAME = 'wait/io/socket/sql/client_connection' and PORT = 0 and THREAD_ID = @thread_id);
select @match_thread_id;
