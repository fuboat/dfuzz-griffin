select case when @@binlog_format like 'ROW' then 1 when not (@@binlog_format like 'ROW') then 0 end;
select case when @@binlog_transaction_compression = 1 then 1 when not (@@binlog_transaction_compression = 1) then 0 end;
