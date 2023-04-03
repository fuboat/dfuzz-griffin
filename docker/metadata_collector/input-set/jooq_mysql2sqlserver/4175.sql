select @temp_ts;
select @@timestamp;
select @@timestamp;
select @@timestamp;
select case when (@@timestamp = @@local.timestamp and @@timestamp = @@session.timestamp) then 1 when not (@@timestamp = @@local.timestamp and @@timestamp = @@session.timestamp) then 0 end;
select case when (@@timestamp = @@local.timestamp and @@timestamp = @@session.timestamp) then 1 when not (@@timestamp = @@local.timestamp and @@timestamp = @@session.timestamp) then 0 end;
select @@timestamp;
