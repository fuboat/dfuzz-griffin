create global temporary table swarm (id other, tbl other, minval other, maxval other);
select * from [temp].sqlite_master where (tbl_name = 'swarm' and type <> 'trigger') order by rowid;
select * from [temp].sqlite_master where (tbl_name = 'swarm' and type <> 'trigger') order by rowid;
begin try drop table s end try begin catch if error_number() != 3701 throw; end catch;
select * from [temp].sqlite_master where (name = 's' and sql = 'CREATE VIRTUAL TABLE s USING swarmvtab(
        ''SELECT :prefix || id, tbl, minval, minval FROM swarm'',
        :prefix=''test.db'',
        missing=missing_db,
        openclose=openclose_db,
        maxopen=5
    )') order by rowid;
select * from [temp].sqlite_master where (name = 's' and sql = 'CREATE VIRTUAL TABLE s USING swarmvtab(
        ''SELECT :prefix || id, tbl, minval, minval FROM swarm'',
        :prefix=''test.db'',
        missing=missing_db,
        openclose=openclose_db,
        maxopen=5
    )') order by rowid;
begin try drop table s end try begin catch if error_number() != 3701 throw; end catch;
select * from [temp].sqlite_master where (name = 's' and sql = 'CREATE VIRTUAL TABLE s USING swarmvtab(
        ''SELECT :prefix || id, tbl, minval, minval FROM swarm'',
        :prefix=''test.db'',
        missing =       ''missing_db'',
        openclose=[openclose_db],
        maxopen = 3
    )') order by rowid;
select * from [temp].sqlite_master where (name = 's' and sql = 'CREATE VIRTUAL TABLE s USING swarmvtab(
        ''SELECT :prefix || id, tbl, minval, minval FROM swarm'',
        :prefix=''test.db'',
        missing =       ''missing_db'',
        openclose=[openclose_db],
        maxopen = 3
    )') order by rowid;
begin try drop table s end try begin catch if error_number() != 3701 throw; end catch;
select * from [temp].sqlite_master where (name = 's' and sql = 'CREATE VIRTUAL TABLE s USING swarmvtab(
        ''SELECT :prefix||''''.''''||:suffix||id, tbl, minval, minval FROM swarm'',
        :prefix=test, :suffix=db,
        missing =       ''missing_db'',
        openclose=[openclose_db],
        maxopen = 1
    )') order by rowid;
select * from [temp].sqlite_master where (name = 's' and sql = 'CREATE VIRTUAL TABLE s USING swarmvtab(
        ''SELECT :prefix||''''.''''||:suffix||id, tbl, minval, minval FROM swarm'',
        :prefix=test, :suffix=db,
        missing =       ''missing_db'',
        openclose=[openclose_db],
        maxopen = 1
    )') order by rowid;
begin try drop table s end try begin catch if error_number() != 3701 throw; end catch;
begin try drop table swarm end try begin catch if error_number() != 3701 throw; end catch;
create global temporary table swarm (file other, tbl other, minval other, maxval other, ctx other);
select * from [temp].sqlite_master where (tbl_name = 'swarm' and type <> 'trigger') order by rowid;
select * from [temp].sqlite_master where (tbl_name = 'swarm' and type <> 'trigger') order by rowid;
begin try drop table s end try begin catch if error_number() != 3701 throw; end catch;
select * from [temp].sqlite_master where (name = 's' and sql = 'CREATE VIRTUAL TABLE s USING swarmvtab(
        ''SELECT file, tbl, minval, minval, ctx FROM swarm'',
        missing=missing_db,
        openclose=openclose_db,
        maxopen=5
    )') order by rowid;
select * from [temp].sqlite_master where (name = 's' and sql = 'CREATE VIRTUAL TABLE s USING swarmvtab(
        ''SELECT file, tbl, minval, minval, ctx FROM swarm'',
        missing=missing_db,
        openclose=openclose_db,
        maxopen=5
    )') order by rowid;
select * from (select file, tbl, minval, minval, ctx from swarm) [alias_114571327] order by 3;
