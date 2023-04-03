select case when @@binlog_format like 'MIXED' then 1 when not (@@binlog_format like 'MIXED') then 0 end;
select case when @@GLOBAL.binlog_order_commits = 0 then 1 when not (@@GLOBAL.binlog_order_commits = 0) then 0 end;
