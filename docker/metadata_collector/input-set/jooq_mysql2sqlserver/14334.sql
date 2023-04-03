select case when count(1) = 0 then 1 when not (count(1) = 0) then 0 end from information_schema.innodb_trx where trx_mysql_thread_id > 0;
select case when 1 <= 1 then 1 when not (1 <= 1) then 0 end;
