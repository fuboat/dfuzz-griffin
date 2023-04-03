select substring_index('READ UNCOMMITTED,READ COMMITTED,REPEATABLE READ,SERIALIZABLE', ',', 1);
select substring('READ UNCOMMITTED,READ COMMITTED,REPEATABLE READ,SERIALIZABLE', (len('READ UNCOMMITTED') + 2), 2147483647);
select case when ('READ UNCOMMITTED' = 'READ UNCOMMITTED' or 'READ UNCOMMITTED' = 'READ COMMITTED') then 1 when not ('READ UNCOMMITTED' = 'READ UNCOMMITTED' or 'READ UNCOMMITTED' = 'READ COMMITTED') then 0 end;
select case when ('STATEMENT' = 'STATEMENT' and '1' = 1) then 1 when not ('STATEMENT' = 'STATEMENT' and '1' = 1) then 0 end;
select substring_index('READ COMMITTED,REPEATABLE READ,SERIALIZABLE', ',', 1);
select substring('READ COMMITTED,REPEATABLE READ,SERIALIZABLE', (len('READ COMMITTED') + 2), 2147483647);
select case when ('READ COMMITTED' = 'READ UNCOMMITTED' or 'READ COMMITTED' = 'READ COMMITTED') then 1 when not ('READ COMMITTED' = 'READ UNCOMMITTED' or 'READ COMMITTED' = 'READ COMMITTED') then 0 end;
select case when ('STATEMENT' = 'STATEMENT' and '1' = 1) then 1 when not ('STATEMENT' = 'STATEMENT' and '1' = 1) then 0 end;
select substring_index('REPEATABLE READ,SERIALIZABLE', ',', 1);
select substring('REPEATABLE READ,SERIALIZABLE', (len('REPEATABLE READ') + 2), 2147483647);
select case when ('REPEATABLE READ' = 'READ UNCOMMITTED' or 'REPEATABLE READ' = 'READ COMMITTED') then 1 when not ('REPEATABLE READ' = 'READ UNCOMMITTED' or 'REPEATABLE READ' = 'READ COMMITTED') then 0 end;
select case when ('STATEMENT' = 'STATEMENT' and '0' = 1) then 1 when not ('STATEMENT' = 'STATEMENT' and '0' = 1) then 0 end;
select substring_index('regular_case,trigger,function', ',', 1);
select substring('regular_case,trigger,function', (len('regular_case') + 2), 2147483647);
select substring_index('trigger,function', ',', 1);
select substring('trigger,function', (len('trigger') + 2), 2147483647);
select charindex(']', '"
              [SELECT count(*) FROM locks_in_regular_case LEFT JOIN
                (SELECT * FROM stronger_or_equal JOIN locks_in_trigger
                 ON locks_in_trigger.LOCK_MODE = stronger WHERE locks_in_trigger.LOCK_TYPE="RECORD") `st_or_eq`
               ON locks_in_regular_case.LOCK_MODE = weaker AND locks_in_regular_case.LOCK_DATA = st_or_eq.LOCK_DATA
               WHERE locks_in_regular_case.LOCK_TYPE="RECORD" AND st_or_eq.LOCK_MODE IS NULL]" = 0');
select (462 - len(substring_index(substring('"
              [SELECT count(*) FROM locks_in_regular_case LEFT JOIN
                (SELECT * FROM stronger_or_equal JOIN locks_in_trigger
                 ON locks_in_trigger.LOCK_MODE = stronger WHERE locks_in_trigger.LOCK_TYPE="RECORD") `st_or_eq`
               ON locks_in_regular_case.LOCK_MODE = weaker AND locks_in_regular_case.LOCK_DATA = st_or_eq.LOCK_DATA
               WHERE locks_in_regular_case.LOCK_TYPE="RECORD" AND st_or_eq.LOCK_MODE IS NULL]" = 0', 1, 462), '[', -1)));
select iif(('SELECT count(*) FROM locks_in_regular_case LEFT JOIN
                (SELECT * FROM stronger_or_equal JOIN locks_in_trigger
                 ON locks_in_trigger.LOCK_MODE = stronger WHERE locks_in_trigger.LOCK_TYPE="RECORD") `st_or_eq`
               ON locks_in_regular_case.LOCK_MODE = weaker AND locks_in_regular_case.LOCK_DATA = st_or_eq.LOCK_DATA
               WHERE locks_in_regular_case.LOCK_TYPE="RECORD" AND st_or_eq.LOCK_MODE IS NULL' like_regex '^[a-zA-Z_][a-zA-Z_0-9]*:'), charindex(':', 'SELECT count(*) FROM locks_in_regular_case LEFT JOIN
                (SELECT * FROM stronger_or_equal JOIN locks_in_trigger
                 ON locks_in_trigger.LOCK_MODE = stronger WHERE locks_in_trigger.LOCK_TYPE="RECORD") `st_or_eq`
               ON locks_in_regular_case.LOCK_MODE = weaker AND locks_in_regular_case.LOCK_DATA = st_or_eq.LOCK_DATA
               WHERE locks_in_regular_case.LOCK_TYPE="RECORD" AND st_or_eq.LOCK_MODE IS NULL'), 0);
select 'SELECT count(*) FROM locks_in_regular_case LEFT JOIN
                (SELECT * FROM stronger_or_equal JOIN locks_in_trigger
                 ON locks_in_trigger.LOCK_MODE = stronger WHERE locks_in_trigger.LOCK_TYPE="RECORD") `st_or_eq`
               ON locks_in_regular_case.LOCK_MODE = weaker AND locks_in_regular_case.LOCK_DATA = st_or_eq.LOCK_DATA
               WHERE locks_in_regular_case.LOCK_TYPE="RECORD" AND st_or_eq.LOCK_MODE IS NULL';
select case when (('SELECT count(*) FROM locks_in_regular_case LEFT JOIN
                (SELECT * FROM stronger_or_equal JOIN locks_in_trigger
                 ON locks_in_trigger.LOCK_MODE = stronger WHERE locks_in_trigger.LOCK_TYPE="RECORD") `st_or_eq`
               ON locks_in_regular_case.LOCK_MODE = weaker AND locks_in_regular_case.LOCK_DATA = st_or_eq.LOCK_DATA
               WHERE locks_in_regular_case.LOCK_TYPE="RECORD" AND st_or_eq.LOCK_MODE IS NULL' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ') then 1 when not ((('SELECT count(*) FROM locks_in_regular_case LEFT JOIN
                (SELECT * FROM stronger_or_equal JOIN locks_in_trigger
                 ON locks_in_trigger.LOCK_MODE = stronger WHERE locks_in_trigger.LOCK_TYPE="RECORD") `st_or_eq`
               ON locks_in_regular_case.LOCK_MODE = weaker AND locks_in_regular_case.LOCK_DATA = st_or_eq.LOCK_DATA
               WHERE locks_in_regular_case.LOCK_TYPE="RECORD" AND st_or_eq.LOCK_MODE IS NULL' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ')) then 0 end;
select charindex(']', '"
              0" = 0');
select '"
              0" = 0';
select case when [
              0] = 0 then 1 when not ([
              0] = 0) then 0 end;
select substring('00', 1, 1);
select substring('00', 2, 2147483647);
select substring('||', 1, (charindex('|', '||') - 1));
select substring('||', (charindex('|', '||') + 1), 2147483647);
select substring('||', 1, (charindex('|', '||') - 1));
select substring('||', (charindex('|', '||') + 1), 2147483647);
select substring('00', 1, 1);
select substring('00', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select replicate('.', (2 - 1));
select substring_index('con2,con2,', ',', 1);
select substring('con2,con2,', (len('con2') + 2), 2147483647);
select substring('0', 1, 1);
select substring('0', 2, 2147483647);
select substring('|', 1, (charindex('|', '|') - 1));
select substring('|', (charindex('|', '|') + 1), 2147483647);
select substring('|', 1, (charindex('|', '|') - 1));
select substring('|', (charindex('|', '|') + 1), 2147483647);
select substring('0', 1, 1);
select substring('0', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select replicate('.', (1 - 1));
select substring_index('con2,', ',', 1);
select substring('con2,', (len('con2') + 2), 2147483647);
select substring_index('function', ',', 1);
select substring('function', (len('function') + 2), 2147483647);
select charindex(']', '"
              [SELECT count(*) FROM locks_in_regular_case LEFT JOIN
                (SELECT * FROM stronger_or_equal JOIN locks_in_function
                 ON locks_in_function.LOCK_MODE = stronger WHERE locks_in_function.LOCK_TYPE="RECORD") `st_or_eq`
               ON locks_in_regular_case.LOCK_MODE = weaker AND locks_in_regular_case.LOCK_DATA = st_or_eq.LOCK_DATA
               WHERE locks_in_regular_case.LOCK_TYPE="RECORD" AND st_or_eq.LOCK_MODE IS NULL]" = 0');
select (465 - len(substring_index(substring('"
              [SELECT count(*) FROM locks_in_regular_case LEFT JOIN
                (SELECT * FROM stronger_or_equal JOIN locks_in_function
                 ON locks_in_function.LOCK_MODE = stronger WHERE locks_in_function.LOCK_TYPE="RECORD") `st_or_eq`
               ON locks_in_regular_case.LOCK_MODE = weaker AND locks_in_regular_case.LOCK_DATA = st_or_eq.LOCK_DATA
               WHERE locks_in_regular_case.LOCK_TYPE="RECORD" AND st_or_eq.LOCK_MODE IS NULL]" = 0', 1, 465), '[', -1)));
select iif(('SELECT count(*) FROM locks_in_regular_case LEFT JOIN
                (SELECT * FROM stronger_or_equal JOIN locks_in_function
                 ON locks_in_function.LOCK_MODE = stronger WHERE locks_in_function.LOCK_TYPE="RECORD") `st_or_eq`
               ON locks_in_regular_case.LOCK_MODE = weaker AND locks_in_regular_case.LOCK_DATA = st_or_eq.LOCK_DATA
               WHERE locks_in_regular_case.LOCK_TYPE="RECORD" AND st_or_eq.LOCK_MODE IS NULL' like_regex '^[a-zA-Z_][a-zA-Z_0-9]*:'), charindex(':', 'SELECT count(*) FROM locks_in_regular_case LEFT JOIN
                (SELECT * FROM stronger_or_equal JOIN locks_in_function
                 ON locks_in_function.LOCK_MODE = stronger WHERE locks_in_function.LOCK_TYPE="RECORD") `st_or_eq`
               ON locks_in_regular_case.LOCK_MODE = weaker AND locks_in_regular_case.LOCK_DATA = st_or_eq.LOCK_DATA
               WHERE locks_in_regular_case.LOCK_TYPE="RECORD" AND st_or_eq.LOCK_MODE IS NULL'), 0);
select 'SELECT count(*) FROM locks_in_regular_case LEFT JOIN
                (SELECT * FROM stronger_or_equal JOIN locks_in_function
                 ON locks_in_function.LOCK_MODE = stronger WHERE locks_in_function.LOCK_TYPE="RECORD") `st_or_eq`
               ON locks_in_regular_case.LOCK_MODE = weaker AND locks_in_regular_case.LOCK_DATA = st_or_eq.LOCK_DATA
               WHERE locks_in_regular_case.LOCK_TYPE="RECORD" AND st_or_eq.LOCK_MODE IS NULL';
select case when (('SELECT count(*) FROM locks_in_regular_case LEFT JOIN
                (SELECT * FROM stronger_or_equal JOIN locks_in_function
                 ON locks_in_function.LOCK_MODE = stronger WHERE locks_in_function.LOCK_TYPE="RECORD") `st_or_eq`
               ON locks_in_regular_case.LOCK_MODE = weaker AND locks_in_regular_case.LOCK_DATA = st_or_eq.LOCK_DATA
               WHERE locks_in_regular_case.LOCK_TYPE="RECORD" AND st_or_eq.LOCK_MODE IS NULL' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ') then 1 when not ((('SELECT count(*) FROM locks_in_regular_case LEFT JOIN
                (SELECT * FROM stronger_or_equal JOIN locks_in_function
                 ON locks_in_function.LOCK_MODE = stronger WHERE locks_in_function.LOCK_TYPE="RECORD") `st_or_eq`
               ON locks_in_regular_case.LOCK_MODE = weaker AND locks_in_regular_case.LOCK_DATA = st_or_eq.LOCK_DATA
               WHERE locks_in_regular_case.LOCK_TYPE="RECORD" AND st_or_eq.LOCK_MODE IS NULL' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ')) then 0 end;
select charindex(']', '"
              0" = 0');
select '"
              0" = 0';
select case when [
              0] = 0 then 1 when not ([
              0] = 0) then 0 end;
select substring('00', 1, 1);
select substring('00', 2, 2147483647);
select substring('||', 1, (charindex('|', '||') - 1));
select substring('||', (charindex('|', '||') + 1), 2147483647);
select substring('||', 1, (charindex('|', '||') - 1));
select substring('||', (charindex('|', '||') + 1), 2147483647);
select substring('00', 1, 1);
select substring('00', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select replicate('.', (2 - 1));
select substring_index('con2,con2,', ',', 1);
select substring('con2,con2,', (len('con2') + 2), 2147483647);
select substring('0', 1, 1);
select substring('0', 2, 2147483647);
select substring('|', 1, (charindex('|', '|') - 1));
select substring('|', (charindex('|', '|') + 1), 2147483647);
select substring('|', 1, (charindex('|', '|') - 1));
select substring('|', (charindex('|', '|') + 1), 2147483647);
select substring('0', 1, 1);
select substring('0', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select replicate('.', (1 - 1));
select substring_index('con2,', ',', 1);
select substring('con2,', (len('con2') + 2), 2147483647);
select substring_index('SERIALIZABLE', ',', 1);
select substring('SERIALIZABLE', (len('SERIALIZABLE') + 2), 2147483647);
select case when ('SERIALIZABLE' = 'READ UNCOMMITTED' or 'SERIALIZABLE' = 'READ COMMITTED') then 1 when not ('SERIALIZABLE' = 'READ UNCOMMITTED' or 'SERIALIZABLE' = 'READ COMMITTED') then 0 end;
select case when ('STATEMENT' = 'STATEMENT' and '0' = 1) then 1 when not ('STATEMENT' = 'STATEMENT' and '0' = 1) then 0 end;
select substring_index('regular_case,trigger,function', ',', 1);
select substring('regular_case,trigger,function', (len('regular_case') + 2), 2147483647);
select substring_index('trigger,function', ',', 1);
select substring('trigger,function', (len('trigger') + 2), 2147483647);
select charindex(']', '"
              [SELECT count(*) FROM locks_in_regular_case LEFT JOIN
                (SELECT * FROM stronger_or_equal JOIN locks_in_trigger
                 ON locks_in_trigger.LOCK_MODE = stronger WHERE locks_in_trigger.LOCK_TYPE="RECORD") `st_or_eq`
               ON locks_in_regular_case.LOCK_MODE = weaker AND locks_in_regular_case.LOCK_DATA = st_or_eq.LOCK_DATA
               WHERE locks_in_regular_case.LOCK_TYPE="RECORD" AND st_or_eq.LOCK_MODE IS NULL]" = 0');
select (462 - len(substring_index(substring('"
              [SELECT count(*) FROM locks_in_regular_case LEFT JOIN
                (SELECT * FROM stronger_or_equal JOIN locks_in_trigger
                 ON locks_in_trigger.LOCK_MODE = stronger WHERE locks_in_trigger.LOCK_TYPE="RECORD") `st_or_eq`
               ON locks_in_regular_case.LOCK_MODE = weaker AND locks_in_regular_case.LOCK_DATA = st_or_eq.LOCK_DATA
               WHERE locks_in_regular_case.LOCK_TYPE="RECORD" AND st_or_eq.LOCK_MODE IS NULL]" = 0', 1, 462), '[', -1)));
select iif(('SELECT count(*) FROM locks_in_regular_case LEFT JOIN
                (SELECT * FROM stronger_or_equal JOIN locks_in_trigger
                 ON locks_in_trigger.LOCK_MODE = stronger WHERE locks_in_trigger.LOCK_TYPE="RECORD") `st_or_eq`
               ON locks_in_regular_case.LOCK_MODE = weaker AND locks_in_regular_case.LOCK_DATA = st_or_eq.LOCK_DATA
               WHERE locks_in_regular_case.LOCK_TYPE="RECORD" AND st_or_eq.LOCK_MODE IS NULL' like_regex '^[a-zA-Z_][a-zA-Z_0-9]*:'), charindex(':', 'SELECT count(*) FROM locks_in_regular_case LEFT JOIN
                (SELECT * FROM stronger_or_equal JOIN locks_in_trigger
                 ON locks_in_trigger.LOCK_MODE = stronger WHERE locks_in_trigger.LOCK_TYPE="RECORD") `st_or_eq`
               ON locks_in_regular_case.LOCK_MODE = weaker AND locks_in_regular_case.LOCK_DATA = st_or_eq.LOCK_DATA
               WHERE locks_in_regular_case.LOCK_TYPE="RECORD" AND st_or_eq.LOCK_MODE IS NULL'), 0);
select 'SELECT count(*) FROM locks_in_regular_case LEFT JOIN
                (SELECT * FROM stronger_or_equal JOIN locks_in_trigger
                 ON locks_in_trigger.LOCK_MODE = stronger WHERE locks_in_trigger.LOCK_TYPE="RECORD") `st_or_eq`
               ON locks_in_regular_case.LOCK_MODE = weaker AND locks_in_regular_case.LOCK_DATA = st_or_eq.LOCK_DATA
               WHERE locks_in_regular_case.LOCK_TYPE="RECORD" AND st_or_eq.LOCK_MODE IS NULL';
select case when (('SELECT count(*) FROM locks_in_regular_case LEFT JOIN
                (SELECT * FROM stronger_or_equal JOIN locks_in_trigger
                 ON locks_in_trigger.LOCK_MODE = stronger WHERE locks_in_trigger.LOCK_TYPE="RECORD") `st_or_eq`
               ON locks_in_regular_case.LOCK_MODE = weaker AND locks_in_regular_case.LOCK_DATA = st_or_eq.LOCK_DATA
               WHERE locks_in_regular_case.LOCK_TYPE="RECORD" AND st_or_eq.LOCK_MODE IS NULL' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ') then 1 when not ((('SELECT count(*) FROM locks_in_regular_case LEFT JOIN
                (SELECT * FROM stronger_or_equal JOIN locks_in_trigger
                 ON locks_in_trigger.LOCK_MODE = stronger WHERE locks_in_trigger.LOCK_TYPE="RECORD") `st_or_eq`
               ON locks_in_regular_case.LOCK_MODE = weaker AND locks_in_regular_case.LOCK_DATA = st_or_eq.LOCK_DATA
               WHERE locks_in_regular_case.LOCK_TYPE="RECORD" AND st_or_eq.LOCK_MODE IS NULL' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ')) then 0 end;
select charindex(']', '"
              0" = 0');
select '"
              0" = 0';
select case when [
              0] = 0 then 1 when not ([
              0] = 0) then 0 end;
select substring('00', 1, 1);
select substring('00', 2, 2147483647);
select substring('||', 1, (charindex('|', '||') - 1));
select substring('||', (charindex('|', '||') + 1), 2147483647);
select substring('||', 1, (charindex('|', '||') - 1));
select substring('||', (charindex('|', '||') + 1), 2147483647);
select substring('00', 1, 1);
select substring('00', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select replicate('.', (2 - 1));
select substring_index('con2,con2,', ',', 1);
select substring('con2,con2,', (len('con2') + 2), 2147483647);
select substring('0', 1, 1);
select substring('0', 2, 2147483647);
select substring('|', 1, (charindex('|', '|') - 1));
select substring('|', (charindex('|', '|') + 1), 2147483647);
select substring('|', 1, (charindex('|', '|') - 1));
select substring('|', (charindex('|', '|') + 1), 2147483647);
select substring('0', 1, 1);
select substring('0', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select replicate('.', (1 - 1));
select substring_index('con2,', ',', 1);
select substring('con2,', (len('con2') + 2), 2147483647);
select substring_index('function', ',', 1);
select substring('function', (len('function') + 2), 2147483647);
select charindex(']', '"
              [SELECT count(*) FROM locks_in_regular_case LEFT JOIN
                (SELECT * FROM stronger_or_equal JOIN locks_in_function
                 ON locks_in_function.LOCK_MODE = stronger WHERE locks_in_function.LOCK_TYPE="RECORD") `st_or_eq`
               ON locks_in_regular_case.LOCK_MODE = weaker AND locks_in_regular_case.LOCK_DATA = st_or_eq.LOCK_DATA
               WHERE locks_in_regular_case.LOCK_TYPE="RECORD" AND st_or_eq.LOCK_MODE IS NULL]" = 0');
select (465 - len(substring_index(substring('"
              [SELECT count(*) FROM locks_in_regular_case LEFT JOIN
                (SELECT * FROM stronger_or_equal JOIN locks_in_function
                 ON locks_in_function.LOCK_MODE = stronger WHERE locks_in_function.LOCK_TYPE="RECORD") `st_or_eq`
               ON locks_in_regular_case.LOCK_MODE = weaker AND locks_in_regular_case.LOCK_DATA = st_or_eq.LOCK_DATA
               WHERE locks_in_regular_case.LOCK_TYPE="RECORD" AND st_or_eq.LOCK_MODE IS NULL]" = 0', 1, 465), '[', -1)));
select iif(('SELECT count(*) FROM locks_in_regular_case LEFT JOIN
                (SELECT * FROM stronger_or_equal JOIN locks_in_function
                 ON locks_in_function.LOCK_MODE = stronger WHERE locks_in_function.LOCK_TYPE="RECORD") `st_or_eq`
               ON locks_in_regular_case.LOCK_MODE = weaker AND locks_in_regular_case.LOCK_DATA = st_or_eq.LOCK_DATA
               WHERE locks_in_regular_case.LOCK_TYPE="RECORD" AND st_or_eq.LOCK_MODE IS NULL' like_regex '^[a-zA-Z_][a-zA-Z_0-9]*:'), charindex(':', 'SELECT count(*) FROM locks_in_regular_case LEFT JOIN
                (SELECT * FROM stronger_or_equal JOIN locks_in_function
                 ON locks_in_function.LOCK_MODE = stronger WHERE locks_in_function.LOCK_TYPE="RECORD") `st_or_eq`
               ON locks_in_regular_case.LOCK_MODE = weaker AND locks_in_regular_case.LOCK_DATA = st_or_eq.LOCK_DATA
               WHERE locks_in_regular_case.LOCK_TYPE="RECORD" AND st_or_eq.LOCK_MODE IS NULL'), 0);
select 'SELECT count(*) FROM locks_in_regular_case LEFT JOIN
                (SELECT * FROM stronger_or_equal JOIN locks_in_function
                 ON locks_in_function.LOCK_MODE = stronger WHERE locks_in_function.LOCK_TYPE="RECORD") `st_or_eq`
               ON locks_in_regular_case.LOCK_MODE = weaker AND locks_in_regular_case.LOCK_DATA = st_or_eq.LOCK_DATA
               WHERE locks_in_regular_case.LOCK_TYPE="RECORD" AND st_or_eq.LOCK_MODE IS NULL';
select case when (('SELECT count(*) FROM locks_in_regular_case LEFT JOIN
                (SELECT * FROM stronger_or_equal JOIN locks_in_function
                 ON locks_in_function.LOCK_MODE = stronger WHERE locks_in_function.LOCK_TYPE="RECORD") `st_or_eq`
               ON locks_in_regular_case.LOCK_MODE = weaker AND locks_in_regular_case.LOCK_DATA = st_or_eq.LOCK_DATA
               WHERE locks_in_regular_case.LOCK_TYPE="RECORD" AND st_or_eq.LOCK_MODE IS NULL' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ') then 1 when not ((('SELECT count(*) FROM locks_in_regular_case LEFT JOIN
                (SELECT * FROM stronger_or_equal JOIN locks_in_function
                 ON locks_in_function.LOCK_MODE = stronger WHERE locks_in_function.LOCK_TYPE="RECORD") `st_or_eq`
               ON locks_in_regular_case.LOCK_MODE = weaker AND locks_in_regular_case.LOCK_DATA = st_or_eq.LOCK_DATA
               WHERE locks_in_regular_case.LOCK_TYPE="RECORD" AND st_or_eq.LOCK_MODE IS NULL' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ')) then 0 end;
select charindex(']', '"
              0" = 0');
select '"
              0" = 0';
select case when [
              0] = 0 then 1 when not ([
              0] = 0) then 0 end;
select substring('00', 1, 1);
select substring('00', 2, 2147483647);
select substring('||', 1, (charindex('|', '||') - 1));
select substring('||', (charindex('|', '||') + 1), 2147483647);
select substring('||', 1, (charindex('|', '||') - 1));
select substring('||', (charindex('|', '||') + 1), 2147483647);
select substring('00', 1, 1);
select substring('00', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select replicate('.', (2 - 1));
select substring_index('con2,con2,', ',', 1);
select substring('con2,con2,', (len('con2') + 2), 2147483647);
select substring('0', 1, 1);
select substring('0', 2, 2147483647);
select substring('|', 1, (charindex('|', '|') - 1));
select substring('|', (charindex('|', '|') + 1), 2147483647);
select substring('|', 1, (charindex('|', '|') - 1));
select substring('|', (charindex('|', '|') + 1), 2147483647);
select substring('0', 1, 1);
select substring('0', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select replicate('.', (1 - 1));
select substring_index('con2,', ',', 1);
select substring('con2,', (len('con2') + 2), 2147483647);
