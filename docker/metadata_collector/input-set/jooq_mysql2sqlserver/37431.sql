select count(*) from information_schema.engines where ((support = 'YES' or support = 'DEFAULT') and engine = 'blackhole');
