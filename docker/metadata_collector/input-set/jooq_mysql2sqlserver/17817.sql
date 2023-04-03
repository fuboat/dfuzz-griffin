select @@datadir;
select @@innodb_page_size;
select case when STATE = 'empty' then 1 when not (STATE = 'empty') then 0 end from INFORMATION_SCHEMA.INNODB_TABLESPACES where NAME = 'undo_003';
select case when STATE = 'empty' then 1 when not (STATE = 'empty') then 0 end from INFORMATION_SCHEMA.INNODB_TABLESPACES where NAME = 'undo_003';
select case when STATE = 'empty' then 1 when not (STATE = 'empty') then 0 end from INFORMATION_SCHEMA.INNODB_TABLESPACES where NAME = 'undo_004';
