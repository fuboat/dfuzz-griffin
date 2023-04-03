select case when (0 + 0 + 0 + 0) > 0 then 1 when not ((0 + 0 + 0 + 0) > 0) then 0 end;
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from performance_schema.threads where ([TYPE] = 'FOREGROUND' and PROCESSLIST_USER like 'user1' and PROCESSLIST_COMMAND = 'Sleep');
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from performance_schema.threads where ([TYPE] = 'FOREGROUND' and PROCESSLIST_USER like 'user2' and PROCESSLIST_STATE = 'Waiting for stored procedure metadata lock');
select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from performance_schema.threads where ([TYPE] = 'FOREGROUND' and PROCESSLIST_USER like 'user%');
