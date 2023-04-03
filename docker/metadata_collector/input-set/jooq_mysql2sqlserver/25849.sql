select count(*) from information_schema.engines where (engine = 'ndbcluster' and support in ('YES', 'DEFAULT'));
