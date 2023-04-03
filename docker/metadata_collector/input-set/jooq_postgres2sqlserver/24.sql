select case when '000000010000000000000003' <= last_archived_wal then 1 when not ('000000010000000000000003' <= last_archived_wal) then 0 end from pg_stat_archiver;
