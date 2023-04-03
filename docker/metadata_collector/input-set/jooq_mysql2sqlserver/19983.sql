select case when @@GLOBAL.tls_version not like '%TLSv1.3%' then 1 when not (@@GLOBAL.tls_version not like '%TLSv1.3%') then 0 end;
select @@datadir;
select @@socket;
select @@port;
