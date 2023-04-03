select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end [running_threads] from performance_schema.threads;
select case when count(plugin_status) = 0 then 1 when not (count(plugin_status) = 0) then 0 end from information_schema.plugins where plugin_name like 'mysqlx';
select case when plugin_status <> 'ACTIVE' then 1 when not (plugin_status <> 'ACTIVE') then 0 end from information_schema.plugins where plugin_name like 'mysqlx';
select 1 from performance_schema.global_status where (VARIABLE_NAME like 'Mysqlx_address' and VARIABLE_VALUE <> '' and VARIABLE_VALUE <> 'UNDEFINED');
select case when count(*) = @@mysqlx_min_worker_threads then 1 when not (count(*) = @@mysqlx_min_worker_threads) then 0 end from performance_schema.threads where name like [thread/mysqlx/worker];
select @@mysqlx_min_worker_threads;
select charindex(']', '[SELECT 2 as `Result`, Result, 1] > 0');
select (33 - len(substring_index(substring('[SELECT 2 as `Result`, Result, 1] > 0', 1, 33), '[', -1)));
select iif(('SELECT 2 as `Result`, Result, 1' like_regex '^[a-zA-Z_][a-zA-Z_0-9]*:'), charindex(':', 'SELECT 2 as `Result`, Result, 1'), 0);
select 'SELECT 2 as `Result`, Result, 1';
select case when (('SELECT 2 as `Result`, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ') then 1 when not ((('SELECT 2 as `Result`, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ')) then 0 end;
select 2 [Result];
select charindex(']', '2 > 0');
select '2 > 0';
select case when 2 > 0 then 1 when not (2 > 0) then 0 end;
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select replicate('.', (2 - 1));
select substring_index('default,default,', ',', 1);
select substring('default,default,', (len('default') + 2), 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select replicate('.', (1 - 1));
select substring_index('default,', ',', 1);
select substring('default,', (len('default') + 2), 2147483647);
select charindex(']', '[SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `CONNECTION_TYPE` is NULL, Result, 1] = 2');
select (168 - len(substring_index(substring('[SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `CONNECTION_TYPE` is NULL, Result, 1] = 2', 1, 168), '[', -1)));
select iif(('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `CONNECTION_TYPE` is NULL, Result, 1' like_regex '^[a-zA-Z_][a-zA-Z_0-9]*:'), charindex(':', 'SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `CONNECTION_TYPE` is NULL, Result, 1'), 0);
select 'SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `CONNECTION_TYPE` is NULL, Result, 1';
select case when (('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `CONNECTION_TYPE` is NULL, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ') then 1 when not ((('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `CONNECTION_TYPE` is NULL, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ')) then 0 end;
select count(*) [Result] from [performance_schema].[threads] where ([name] like [thread/mysqlx/worker] and [CONNECTION_TYPE] is null);
select charindex(']', '2 = 2');
select '2 = 2';
select case when 2 = 2 then 1 when not (2 = 2) then 0 end;
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select replicate('.', (2 - 1));
select substring_index('default,default,', ',', 1);
select substring('default,default,', (len('default') + 2), 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select replicate('.', (1 - 1));
select substring_index('default,', ',', 1);
select substring('default,', (len('default') + 2), 2147483647);
select charindex(']', '[SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_USER` is NULL, Result, 1] = 2');
select (169 - len(substring_index(substring('[SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_USER` is NULL, Result, 1] = 2', 1, 169), '[', -1)));
select iif(('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_USER` is NULL, Result, 1' like_regex '^[a-zA-Z_][a-zA-Z_0-9]*:'), charindex(':', 'SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_USER` is NULL, Result, 1'), 0);
select 'SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_USER` is NULL, Result, 1';
select case when (('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_USER` is NULL, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ') then 1 when not ((('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_USER` is NULL, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ')) then 0 end;
select count(*) [Result] from [performance_schema].[threads] where ([name] like [thread/mysqlx/worker] and [PROCESSLIST_USER] is null);
select charindex(']', '2 = 2');
select '2 = 2';
select case when 2 = 2 then 1 when not (2 = 2) then 0 end;
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select replicate('.', (2 - 1));
select substring_index('default,default,', ',', 1);
select substring('default,default,', (len('default') + 2), 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select replicate('.', (1 - 1));
select substring_index('default,', ',', 1);
select substring('default,', (len('default') + 2), 2147483647);
select charindex(']', '[SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_HOST` is NULL, Result, 1] = 2');
select (169 - len(substring_index(substring('[SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_HOST` is NULL, Result, 1] = 2', 1, 169), '[', -1)));
select iif(('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_HOST` is NULL, Result, 1' like_regex '^[a-zA-Z_][a-zA-Z_0-9]*:'), charindex(':', 'SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_HOST` is NULL, Result, 1'), 0);
select 'SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_HOST` is NULL, Result, 1';
select case when (('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_HOST` is NULL, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ') then 1 when not ((('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_HOST` is NULL, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ')) then 0 end;
select count(*) [Result] from [performance_schema].[threads] where ([name] like [thread/mysqlx/worker] and [PROCESSLIST_HOST] is null);
select charindex(']', '2 = 2');
select '2 = 2';
select case when 2 = 2 then 1 when not (2 = 2) then 0 end;
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select replicate('.', (2 - 1));
select substring_index('default,default,', ',', 1);
select substring('default,default,', (len('default') + 2), 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select replicate('.', (1 - 1));
select substring_index('default,', ',', 1);
select substring('default,', (len('default') + 2), 2147483647);
select charindex(']', '[SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_DB` is NULL, Result, 1] = 2');
select (167 - len(substring_index(substring('[SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_DB` is NULL, Result, 1] = 2', 1, 167), '[', -1)));
select iif(('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_DB` is NULL, Result, 1' like_regex '^[a-zA-Z_][a-zA-Z_0-9]*:'), charindex(':', 'SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_DB` is NULL, Result, 1'), 0);
select 'SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_DB` is NULL, Result, 1';
select case when (('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_DB` is NULL, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ') then 1 when not ((('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_DB` is NULL, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ')) then 0 end;
select count(*) [Result] from [performance_schema].[threads] where ([name] like [thread/mysqlx/worker] and [PROCESSLIST_DB] is null);
select charindex(']', '2 = 2');
select '2 = 2';
select case when 2 = 2 then 1 when not (2 = 2) then 0 end;
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select replicate('.', (2 - 1));
select substring_index('default,default,', ',', 1);
select substring('default,default,', (len('default') + 2), 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select replicate('.', (1 - 1));
select substring_index('default,', ',', 1);
select substring('default,', (len('default') + 2), 2147483647);
select charindex(']', '[SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_COMMAND` is NULL, Result, 1] = 2');
select (172 - len(substring_index(substring('[SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_COMMAND` is NULL, Result, 1] = 2', 1, 172), '[', -1)));
select iif(('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_COMMAND` is NULL, Result, 1' like_regex '^[a-zA-Z_][a-zA-Z_0-9]*:'), charindex(':', 'SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_COMMAND` is NULL, Result, 1'), 0);
select 'SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_COMMAND` is NULL, Result, 1';
select case when (('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_COMMAND` is NULL, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ') then 1 when not ((('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_COMMAND` is NULL, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ')) then 0 end;
select count(*) [Result] from [performance_schema].[threads] where ([name] like [thread/mysqlx/worker] and [PROCESSLIST_COMMAND] is null);
select charindex(']', '2 = 2');
select '2 = 2';
select case when 2 = 2 then 1 when not (2 = 2) then 0 end;
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select replicate('.', (2 - 1));
select substring_index('default,default,', ',', 1);
select substring('default,default,', (len('default') + 2), 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select replicate('.', (1 - 1));
select substring_index('default,', ',', 1);
select substring('default,', (len('default') + 2), 2147483647);
select charindex(']', '[SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_TIME` is NULL, Result, 1] = 2');
select (169 - len(substring_index(substring('[SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_TIME` is NULL, Result, 1] = 2', 1, 169), '[', -1)));
select iif(('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_TIME` is NULL, Result, 1' like_regex '^[a-zA-Z_][a-zA-Z_0-9]*:'), charindex(':', 'SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_TIME` is NULL, Result, 1'), 0);
select 'SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_TIME` is NULL, Result, 1';
select case when (('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_TIME` is NULL, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ') then 1 when not ((('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_TIME` is NULL, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ')) then 0 end;
select count(*) [Result] from [performance_schema].[threads] where ([name] like [thread/mysqlx/worker] and [PROCESSLIST_TIME] is null);
select charindex(']', '2 = 2');
select '2 = 2';
select case when 2 = 2 then 1 when not (2 = 2) then 0 end;
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select replicate('.', (2 - 1));
select substring_index('default,default,', ',', 1);
select substring('default,default,', (len('default') + 2), 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select replicate('.', (1 - 1));
select substring_index('default,', ',', 1);
select substring('default,', (len('default') + 2), 2147483647);
select charindex(']', '[SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_STATE` is NULL, Result, 1] = 2');
select (170 - len(substring_index(substring('[SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_STATE` is NULL, Result, 1] = 2', 1, 170), '[', -1)));
select iif(('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_STATE` is NULL, Result, 1' like_regex '^[a-zA-Z_][a-zA-Z_0-9]*:'), charindex(':', 'SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_STATE` is NULL, Result, 1'), 0);
select 'SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_STATE` is NULL, Result, 1';
select case when (('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_STATE` is NULL, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ') then 1 when not ((('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_STATE` is NULL, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ')) then 0 end;
select count(*) [Result] from [performance_schema].[threads] where ([name] like [thread/mysqlx/worker] and [PROCESSLIST_STATE] is null);
select charindex(']', '2 = 2');
select '2 = 2';
select case when 2 = 2 then 1 when not (2 = 2) then 0 end;
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select replicate('.', (2 - 1));
select substring_index('default,default,', ',', 1);
select substring('default,default,', (len('default') + 2), 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select replicate('.', (1 - 1));
select substring_index('default,', ',', 1);
select substring('default,', (len('default') + 2), 2147483647);
select charindex(']', '[SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_INFO` is NULL, Result, 1] = 2');
select (169 - len(substring_index(substring('[SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_INFO` is NULL, Result, 1] = 2', 1, 169), '[', -1)));
select iif(('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_INFO` is NULL, Result, 1' like_regex '^[a-zA-Z_][a-zA-Z_0-9]*:'), charindex(':', 'SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_INFO` is NULL, Result, 1'), 0);
select 'SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_INFO` is NULL, Result, 1';
select case when (('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_INFO` is NULL, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ') then 1 when not ((('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_INFO` is NULL, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ')) then 0 end;
select count(*) [Result] from [performance_schema].[threads] where ([name] like [thread/mysqlx/worker] and [PROCESSLIST_INFO] is null);
select charindex(']', '2 = 2');
select '2 = 2';
select case when 2 = 2 then 1 when not (2 = 2) then 0 end;
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select replicate('.', (2 - 1));
select substring_index('default,default,', ',', 1);
select substring('default,default,', (len('default') + 2), 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select replicate('.', (1 - 1));
select substring_index('default,', ',', 1);
select substring('default,', (len('default') + 2), 2147483647);
select charindex(']', '[SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_COMMAND` is NULL, Result, 1] = 2');
select (172 - len(substring_index(substring('[SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_COMMAND` is NULL, Result, 1] = 2', 1, 172), '[', -1)));
select iif(('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_COMMAND` is NULL, Result, 1' like_regex '^[a-zA-Z_][a-zA-Z_0-9]*:'), charindex(':', 'SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_COMMAND` is NULL, Result, 1'), 0);
select 'SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_COMMAND` is NULL, Result, 1';
select case when (('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_COMMAND` is NULL, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ') then 1 when not ((('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_COMMAND` is NULL, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ')) then 0 end;
select count(*) [Result] from [performance_schema].[threads] where ([name] like [thread/mysqlx/worker] and [PROCESSLIST_COMMAND] is null);
select charindex(']', '2 = 2');
select '2 = 2';
select case when 2 = 2 then 1 when not (2 = 2) then 0 end;
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select replicate('.', (2 - 1));
select substring_index('default,default,', ',', 1);
select substring('default,default,', (len('default') + 2), 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select replicate('.', (1 - 1));
select substring_index('default,', ',', 1);
select substring('default,', (len('default') + 2), 2147483647);
select charindex(']', '[SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_ID` is NULL, Result, 1] = 2');
select (167 - len(substring_index(substring('[SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_ID` is NULL, Result, 1] = 2', 1, 167), '[', -1)));
select iif(('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_ID` is NULL, Result, 1' like_regex '^[a-zA-Z_][a-zA-Z_0-9]*:'), charindex(':', 'SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_ID` is NULL, Result, 1'), 0);
select 'SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_ID` is NULL, Result, 1';
select case when (('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_ID` is NULL, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ') then 1 when not ((('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_ID` is NULL, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ')) then 0 end;
select count(*) [Result] from [performance_schema].[threads] where ([name] like [thread/mysqlx/worker] and [PROCESSLIST_ID] is null);
select charindex(']', '2 = 2');
select '2 = 2';
select case when 2 = 2 then 1 when not (2 = 2) then 0 end;
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select replicate('.', (2 - 1));
select substring_index('default,default,', ',', 1);
select substring('default,default,', (len('default') + 2), 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select replicate('.', (1 - 1));
select substring_index('default,', ',', 1);
select substring('default,', (len('default') + 2), 2147483647);
select case when count(*) = @@mysqlx_min_worker_threads then 1 when not (count(*) = @@mysqlx_min_worker_threads) then 0 end from performance_schema.threads where name like [thread/mysqlx/worker];
select @@mysqlx_min_worker_threads;
select charindex(']', '[SELECT 2 as `Result`, Result, 1] > 0');
select (33 - len(substring_index(substring('[SELECT 2 as `Result`, Result, 1] > 0', 1, 33), '[', -1)));
select iif(('SELECT 2 as `Result`, Result, 1' like_regex '^[a-zA-Z_][a-zA-Z_0-9]*:'), charindex(':', 'SELECT 2 as `Result`, Result, 1'), 0);
select 'SELECT 2 as `Result`, Result, 1';
select case when (('SELECT 2 as `Result`, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ') then 1 when not ((('SELECT 2 as `Result`, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ')) then 0 end;
select 2 [Result];
select charindex(']', '2 > 0');
select '2 > 0';
select case when 2 > 0 then 1 when not (2 > 0) then 0 end;
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select replicate('.', (2 - 1));
select substring_index('default,default,', ',', 1);
select substring('default,default,', (len('default') + 2), 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select replicate('.', (1 - 1));
select substring_index('default,', ',', 1);
select substring('default,', (len('default') + 2), 2147483647);
select charindex(']', '[SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `CONNECTION_TYPE` is NULL, Result, 1] = 2');
select (168 - len(substring_index(substring('[SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `CONNECTION_TYPE` is NULL, Result, 1] = 2', 1, 168), '[', -1)));
select iif(('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `CONNECTION_TYPE` is NULL, Result, 1' like_regex '^[a-zA-Z_][a-zA-Z_0-9]*:'), charindex(':', 'SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `CONNECTION_TYPE` is NULL, Result, 1'), 0);
select 'SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `CONNECTION_TYPE` is NULL, Result, 1';
select case when (('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `CONNECTION_TYPE` is NULL, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ') then 1 when not ((('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `CONNECTION_TYPE` is NULL, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ')) then 0 end;
select count(*) [Result] from [performance_schema].[threads] where ([name] like [thread/mysqlx/worker] and [CONNECTION_TYPE] is null);
select charindex(']', '2 = 2');
select '2 = 2';
select case when 2 = 2 then 1 when not (2 = 2) then 0 end;
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select replicate('.', (2 - 1));
select substring_index('default,default,', ',', 1);
select substring('default,default,', (len('default') + 2), 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select replicate('.', (1 - 1));
select substring_index('default,', ',', 1);
select substring('default,', (len('default') + 2), 2147483647);
select charindex(']', '[SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_USER` is NULL, Result, 1] = 2');
select (169 - len(substring_index(substring('[SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_USER` is NULL, Result, 1] = 2', 1, 169), '[', -1)));
select iif(('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_USER` is NULL, Result, 1' like_regex '^[a-zA-Z_][a-zA-Z_0-9]*:'), charindex(':', 'SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_USER` is NULL, Result, 1'), 0);
select 'SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_USER` is NULL, Result, 1';
select case when (('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_USER` is NULL, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ') then 1 when not ((('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_USER` is NULL, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ')) then 0 end;
select count(*) [Result] from [performance_schema].[threads] where ([name] like [thread/mysqlx/worker] and [PROCESSLIST_USER] is null);
select charindex(']', '2 = 2');
select '2 = 2';
select case when 2 = 2 then 1 when not (2 = 2) then 0 end;
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select replicate('.', (2 - 1));
select substring_index('default,default,', ',', 1);
select substring('default,default,', (len('default') + 2), 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select replicate('.', (1 - 1));
select substring_index('default,', ',', 1);
select substring('default,', (len('default') + 2), 2147483647);
select charindex(']', '[SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_HOST` is NULL, Result, 1] = 2');
select (169 - len(substring_index(substring('[SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_HOST` is NULL, Result, 1] = 2', 1, 169), '[', -1)));
select iif(('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_HOST` is NULL, Result, 1' like_regex '^[a-zA-Z_][a-zA-Z_0-9]*:'), charindex(':', 'SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_HOST` is NULL, Result, 1'), 0);
select 'SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_HOST` is NULL, Result, 1';
select case when (('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_HOST` is NULL, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ') then 1 when not ((('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_HOST` is NULL, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ')) then 0 end;
select count(*) [Result] from [performance_schema].[threads] where ([name] like [thread/mysqlx/worker] and [PROCESSLIST_HOST] is null);
select charindex(']', '2 = 2');
select '2 = 2';
select case when 2 = 2 then 1 when not (2 = 2) then 0 end;
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select replicate('.', (2 - 1));
select substring_index('default,default,', ',', 1);
select substring('default,default,', (len('default') + 2), 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select replicate('.', (1 - 1));
select substring_index('default,', ',', 1);
select substring('default,', (len('default') + 2), 2147483647);
select charindex(']', '[SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_DB` is NULL, Result, 1] = 2');
select (167 - len(substring_index(substring('[SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_DB` is NULL, Result, 1] = 2', 1, 167), '[', -1)));
select iif(('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_DB` is NULL, Result, 1' like_regex '^[a-zA-Z_][a-zA-Z_0-9]*:'), charindex(':', 'SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_DB` is NULL, Result, 1'), 0);
select 'SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_DB` is NULL, Result, 1';
select case when (('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_DB` is NULL, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ') then 1 when not ((('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_DB` is NULL, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ')) then 0 end;
select count(*) [Result] from [performance_schema].[threads] where ([name] like [thread/mysqlx/worker] and [PROCESSLIST_DB] is null);
select charindex(']', '2 = 2');
select '2 = 2';
select case when 2 = 2 then 1 when not (2 = 2) then 0 end;
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select replicate('.', (2 - 1));
select substring_index('default,default,', ',', 1);
select substring('default,default,', (len('default') + 2), 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select replicate('.', (1 - 1));
select substring_index('default,', ',', 1);
select substring('default,', (len('default') + 2), 2147483647);
select charindex(']', '[SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_COMMAND` is NULL, Result, 1] = 2');
select (172 - len(substring_index(substring('[SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_COMMAND` is NULL, Result, 1] = 2', 1, 172), '[', -1)));
select iif(('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_COMMAND` is NULL, Result, 1' like_regex '^[a-zA-Z_][a-zA-Z_0-9]*:'), charindex(':', 'SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_COMMAND` is NULL, Result, 1'), 0);
select 'SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_COMMAND` is NULL, Result, 1';
select case when (('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_COMMAND` is NULL, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ') then 1 when not ((('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_COMMAND` is NULL, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ')) then 0 end;
select count(*) [Result] from [performance_schema].[threads] where ([name] like [thread/mysqlx/worker] and [PROCESSLIST_COMMAND] is null);
select charindex(']', '2 = 2');
select '2 = 2';
select case when 2 = 2 then 1 when not (2 = 2) then 0 end;
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select replicate('.', (2 - 1));
select substring_index('default,default,', ',', 1);
select substring('default,default,', (len('default') + 2), 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select replicate('.', (1 - 1));
select substring_index('default,', ',', 1);
select substring('default,', (len('default') + 2), 2147483647);
select charindex(']', '[SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_TIME` is NULL, Result, 1] = 2');
select (169 - len(substring_index(substring('[SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_TIME` is NULL, Result, 1] = 2', 1, 169), '[', -1)));
select iif(('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_TIME` is NULL, Result, 1' like_regex '^[a-zA-Z_][a-zA-Z_0-9]*:'), charindex(':', 'SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_TIME` is NULL, Result, 1'), 0);
select 'SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_TIME` is NULL, Result, 1';
select case when (('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_TIME` is NULL, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ') then 1 when not ((('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_TIME` is NULL, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ')) then 0 end;
select count(*) [Result] from [performance_schema].[threads] where ([name] like [thread/mysqlx/worker] and [PROCESSLIST_TIME] is null);
select charindex(']', '2 = 2');
select '2 = 2';
select case when 2 = 2 then 1 when not (2 = 2) then 0 end;
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select replicate('.', (2 - 1));
select substring_index('default,default,', ',', 1);
select substring('default,default,', (len('default') + 2), 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select replicate('.', (1 - 1));
select substring_index('default,', ',', 1);
select substring('default,', (len('default') + 2), 2147483647);
select charindex(']', '[SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_STATE` is NULL, Result, 1] = 2');
select (170 - len(substring_index(substring('[SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_STATE` is NULL, Result, 1] = 2', 1, 170), '[', -1)));
select iif(('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_STATE` is NULL, Result, 1' like_regex '^[a-zA-Z_][a-zA-Z_0-9]*:'), charindex(':', 'SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_STATE` is NULL, Result, 1'), 0);
select 'SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_STATE` is NULL, Result, 1';
select case when (('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_STATE` is NULL, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ') then 1 when not ((('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_STATE` is NULL, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ')) then 0 end;
select count(*) [Result] from [performance_schema].[threads] where ([name] like [thread/mysqlx/worker] and [PROCESSLIST_STATE] is null);
select charindex(']', '2 = 2');
select '2 = 2';
select case when 2 = 2 then 1 when not (2 = 2) then 0 end;
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select replicate('.', (2 - 1));
select substring_index('default,default,', ',', 1);
select substring('default,default,', (len('default') + 2), 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select replicate('.', (1 - 1));
select substring_index('default,', ',', 1);
select substring('default,', (len('default') + 2), 2147483647);
select charindex(']', '[SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_INFO` is NULL, Result, 1] = 2');
select (169 - len(substring_index(substring('[SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_INFO` is NULL, Result, 1] = 2', 1, 169), '[', -1)));
select iif(('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_INFO` is NULL, Result, 1' like_regex '^[a-zA-Z_][a-zA-Z_0-9]*:'), charindex(':', 'SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_INFO` is NULL, Result, 1'), 0);
select 'SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_INFO` is NULL, Result, 1';
select case when (('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_INFO` is NULL, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ') then 1 when not ((('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_INFO` is NULL, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ')) then 0 end;
select count(*) [Result] from [performance_schema].[threads] where ([name] like [thread/mysqlx/worker] and [PROCESSLIST_INFO] is null);
select charindex(']', '2 = 2');
select '2 = 2';
select case when 2 = 2 then 1 when not (2 = 2) then 0 end;
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select replicate('.', (2 - 1));
select substring_index('default,default,', ',', 1);
select substring('default,default,', (len('default') + 2), 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select replicate('.', (1 - 1));
select substring_index('default,', ',', 1);
select substring('default,', (len('default') + 2), 2147483647);
select charindex(']', '[SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_COMMAND` is NULL, Result, 1] = 2');
select (172 - len(substring_index(substring('[SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_COMMAND` is NULL, Result, 1] = 2', 1, 172), '[', -1)));
select iif(('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_COMMAND` is NULL, Result, 1' like_regex '^[a-zA-Z_][a-zA-Z_0-9]*:'), charindex(':', 'SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_COMMAND` is NULL, Result, 1'), 0);
select 'SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_COMMAND` is NULL, Result, 1';
select case when (('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_COMMAND` is NULL, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ') then 1 when not ((('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_COMMAND` is NULL, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ')) then 0 end;
select count(*) [Result] from [performance_schema].[threads] where ([name] like [thread/mysqlx/worker] and [PROCESSLIST_COMMAND] is null);
select charindex(']', '2 = 2');
select '2 = 2';
select case when 2 = 2 then 1 when not (2 = 2) then 0 end;
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select replicate('.', (2 - 1));
select substring_index('default,default,', ',', 1);
select substring('default,default,', (len('default') + 2), 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select replicate('.', (1 - 1));
select substring_index('default,', ',', 1);
select substring('default,', (len('default') + 2), 2147483647);
select charindex(']', '[SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_ID` is NULL, Result, 1] = 2');
select (167 - len(substring_index(substring('[SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_ID` is NULL, Result, 1] = 2', 1, 167), '[', -1)));
select iif(('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_ID` is NULL, Result, 1' like_regex '^[a-zA-Z_][a-zA-Z_0-9]*:'), charindex(':', 'SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_ID` is NULL, Result, 1'), 0);
select 'SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_ID` is NULL, Result, 1';
select case when (('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_ID` is NULL, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ') then 1 when not ((('SELECT COUNT(*) as `Result` FROM `performance_schema`.`threads`
                     WHERE `name` LIKE "thread/mysqlx/worker" and `PROCESSLIST_ID` is NULL, Result, 1' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ')) then 0 end;
select count(*) [Result] from [performance_schema].[threads] where ([name] like [thread/mysqlx/worker] and [PROCESSLIST_ID] is null);
select charindex(']', '2 = 2');
select '2 = 2';
select case when 2 = 2 then 1 when not (2 = 2) then 0 end;
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select replicate('.', (2 - 1));
select substring_index('default,default,', ',', 1);
select substring('default,default,', (len('default') + 2), 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select replicate('.', (1 - 1));
select substring_index('default,', ',', 1);
select substring('default,', (len('default') + 2), 2147483647);
select case when len([0]) = 0 then 1 when not (len([0]) = 0) then 0 end;
select trim(substring(['Mysqlx_sessions'], (len(['Mysqlx_sessions']) + 2), 2147483647));
select trim(substring([0], (len([0]) + 2), 2147483647));
select case when VARIABLE_VALUE = 0 then 1 when not (VARIABLE_VALUE = 0) then 0 end from performance_schema.global_status where VARIABLE_NAME = 'Mysqlx_sessions';
select case when closed = accepted then 1 when not (closed = accepted) then 0 end from (select VARIABLE_VALUE closed from performance_schema.global_status where VARIABLE_NAME = [Mysqlx_connections_closed]) t1, (select VARIABLE_VALUE accepted from performance_schema.global_status where VARIABLE_NAME = [Mysqlx_connections_accepted]) t2;
