select count(*) from information_schema.processlist where (user = 'user3' and info is not null and state = 'Waiting for table metadata lock');
