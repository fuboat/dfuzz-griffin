select case when @@thread_handling like 'one-thread-per-connection' then 1 when not (@@thread_handling like 'one-thread-per-connection') then 0 end;
select @@global.wait_timeout;
