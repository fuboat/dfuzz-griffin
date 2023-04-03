select @@datadir;
select case when @@binlog_format like 'STATEMENT' then 1 when not (@@binlog_format like 'STATEMENT') then 0 end;
select case when @@GLOBAL.master_info_repository = 'FILE' then 1 when not (@@GLOBAL.master_info_repository = 'FILE') then 0 end;
select case when @@GLOBAL.relay_log_info_repository = 'FILE' then 1 when not (@@GLOBAL.relay_log_info_repository = 'FILE') then 0 end;
select case when (0 = 1 or 0 = 1) then 1 when not (0 = 1 or 0 = 1) then 0 end;
select case when @@GLOBAL.replica_parallel_workers = 0 then 1 when not (@@GLOBAL.replica_parallel_workers = 0) then 0 end;
select case when @@GLOBAL.replica_parallel_type <> 'DATABASE' then 1 when not (@@GLOBAL.replica_parallel_type <> 'DATABASE') then 0 end;
