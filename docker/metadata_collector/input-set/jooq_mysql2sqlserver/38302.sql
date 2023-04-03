select variable_value from performance_schema.global_status where lower(variable_name) = 'innodb_page_size';
select case when 16384 not in (4096, 8192, 16384, 32768, 65536) then 1 when not (16384 not in (4096, 8192, 16384, 32768, 65536)) then 0 end;
select (cast(4 as varchar(max)) + 'k');
select (cast(4 as varchar(max)) + 'karamel');
select (cast(4 as varchar(max)) + 'caramel');
select (65536 * 4);
select (4096 + 1);
select @@server_id;
