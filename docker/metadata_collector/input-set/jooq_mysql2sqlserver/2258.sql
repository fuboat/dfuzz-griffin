select @@global.key_buffer_size;
select case when @@global.key_buffer_size = @start_value then 1 when not (@@global.key_buffer_size = @start_value) then 0 end;
select @@global.key_buffer_size;
select @@global.key_buffer_size;
select @@global.key_buffer_size;
select @@global.key_buffer_size;
