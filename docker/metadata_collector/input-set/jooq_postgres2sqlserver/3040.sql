select cast(setting as int) from pg_settings where name = 'block_size';
