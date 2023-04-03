select case when @@session.max_allowed_packet > 0 then 1 when not (@@session.max_allowed_packet > 0) then 0 end;
select case when @@session.net_buffer_length > 0 then 1 when not (@@session.net_buffer_length > 0) then 0 end;
select @@global.max_allowed_packet;
select @@global.net_buffer_length;
