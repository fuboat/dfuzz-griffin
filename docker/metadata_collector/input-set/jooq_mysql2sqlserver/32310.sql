select case when @@binlog_transaction_compression = 1 then 1 when not (@@binlog_transaction_compression = 1) then 0 end;
select case when (@@binlog_format like 'MIXED' or @@binlog_format like 'ROW') then 1 when not (@@binlog_format like 'MIXED' or @@binlog_format like 'ROW') then 0 end;
select case when @@GLOBAL.replica_parallel_workers <> 0 then 1 when not (@@GLOBAL.replica_parallel_workers <> 0) then 0 end;
