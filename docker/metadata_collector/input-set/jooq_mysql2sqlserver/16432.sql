select case when @@binlog_format like 'STATEMENT' then 1 when not (@@binlog_format like 'STATEMENT') then 0 end;
select @@SESSION.BINLOG_FORMAT;
select @@log_bin_trust_function_creators;
