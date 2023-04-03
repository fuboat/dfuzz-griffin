select (2 * 10);
select 1 from INFORMATION_SCHEMA.PROCESSLIST where (ID = 255 and STATE = 'Searching rows for update');
select (2 * 10);
select 1 from INFORMATION_SCHEMA.PROCESSLIST where (ID = 255 and STATE = 'Searching rows for update');
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.innodb_trx where (trx_query = 'SELECT a FROM t1 WHERE a=1 FOR UPDATE' and trx_operation_state = 'starting index read' and trx_state = 'LOCK WAIT');
select case when 1 <= 1 then 1 when not (1 <= 1) then 0 end;
