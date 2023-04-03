select case when @@binlog_format = 'STATEMENT' then 1 when not (@@binlog_format = 'STATEMENT') then 0 end;
select case when (@@global.log_bin = 1 and @@global.binlog_format = 'ROW') then 1 when not (@@global.log_bin = 1 and @@global.binlog_format = 'ROW') then 0 end;
select case when charindex('loosescan', @@optimizer_switch) > 0 then 1 when not (charindex('loosescan', @@optimizer_switch) > 0) then 0 end;
select case when charindex('firstmatch', @@optimizer_switch) > 0 then 1 when not (charindex('firstmatch', @@optimizer_switch) > 0) then 0 end;
select case when charindex('duplicateweedout', @@optimizer_switch) > 0 then 1 when not (charindex('duplicateweedout', @@optimizer_switch) > 0) then 0 end;
select case when charindex('index_condition_pushdown', @@optimizer_switch) > 0 then 1 when not (charindex('index_condition_pushdown', @@optimizer_switch) > 0) then 0 end;
select case when charindex('mrr', @@optimizer_switch) > 0 then 1 when not (charindex('mrr', @@optimizer_switch) > 0) then 0 end;
select case when (@@global.log_bin = 1 and @@global.binlog_format = 'ROW') then 1 when not (@@global.log_bin = 1 and @@global.binlog_format = 'ROW') then 0 end;
