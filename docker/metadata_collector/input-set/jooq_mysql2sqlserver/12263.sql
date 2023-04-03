select case when @@global.transaction_isolation = 'REPEATABLE-READ' then 1 when not (@@global.transaction_isolation = 'REPEATABLE-READ') then 0 end;
