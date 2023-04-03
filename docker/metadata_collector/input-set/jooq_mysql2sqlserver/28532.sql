select @@session.myisam_sort_buffer_size;
select case when @@session.myisam_sort_buffer_size > 4294967295 then 1 when not (@@session.myisam_sort_buffer_size > 4294967295) then 0 end;
select case when (0 + 0 + 0 + 0) > 0 then 1 when not ((0 + 0 + 0 + 0) > 0) then 0 end;
