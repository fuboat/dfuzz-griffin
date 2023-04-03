select case when @my_client_connections <> 1 then 1 when not (@my_client_connections <> 1) then 0 end;
select @my_thread_id;
select @my_object_instance_begin;
