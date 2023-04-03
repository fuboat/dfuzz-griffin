select case when (support = 'YES' or support = 'DEFAULT') then 1 when not (support = 'YES' or support = 'DEFAULT') then 0 end from information_schema.engines where engine = 'archive';
select count(*) from information_schema.engines where ((support = 'YES' or support = 'DEFAULT') and engine = 'federated');
