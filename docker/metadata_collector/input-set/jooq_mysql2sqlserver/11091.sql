select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.innodb_trx where (trx_query = 'INSERT INTO t1 VALUES (2, 2, 3) ON DUPLICATE KEY UPDATE c=VALUES(c)' and trx_operation_state = 'inserting' and trx_state = 'LOCK WAIT');
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from information_schema.innodb_trx where (trx_query = 'INSERT INTO t1 VALUES (2, 2, 3) ON DUPLICATE KEY UPDATE c=VALUES(c)' and trx_operation_state = 'inserting' and trx_state = 'LOCK WAIT');
select case when 1 <= 1 then 1 when not (1 <= 1) then 0 end;
