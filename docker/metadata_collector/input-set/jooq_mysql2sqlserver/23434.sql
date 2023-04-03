select case when count(*) <> 2 then 1 when not (count(*) <> 2) then 0 end from information_schema.innodb_tablespaces where space_type = 'Undo';
select @@datadir;
select case when STATE = 'empty' then 1 when not (STATE = 'empty') then 0 end from INFORMATION_SCHEMA.INNODB_TABLESPACES where NAME = 'undo_003';
select case when STATE = 'empty' then 1 when not (STATE = 'empty') then 0 end from INFORMATION_SCHEMA.INNODB_TABLESPACES where NAME = 'undo_003';
select case when STATE = 'empty' then 1 when not (STATE = 'empty') then 0 end from INFORMATION_SCHEMA.INNODB_TABLESPACES where NAME = 'undo_004';
select case when STATE = 'empty' then 1 when not (STATE = 'empty') then 0 end from INFORMATION_SCHEMA.INNODB_TABLESPACES where NAME = 'undo_005';
select case when STATE = 'empty' then 1 when not (STATE = 'empty') then 0 end from INFORMATION_SCHEMA.INNODB_TABLESPACES where NAME = 'undo_006';
select case when STATE = 'empty' then 1 when not (STATE = 'empty') then 0 end from INFORMATION_SCHEMA.INNODB_TABLESPACES where NAME = 'undo_007';
select case when STATE = 'empty' then 1 when not (STATE = 'empty') then 0 end from INFORMATION_SCHEMA.INNODB_TABLESPACES where NAME = 'undo_008';
