select case when @@binlog_format like 'ROW' then 1 when not (@@binlog_format like 'ROW') then 0 end;
select @@GLOBAL.binlog_group_commit_sync_delay;
select @@GLOBAL.binlog_group_commit_sync_no_delay_count;
