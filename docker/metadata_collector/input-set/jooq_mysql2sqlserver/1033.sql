select case when count(*) = 3 then 1 when not (count(*) = 3) then 0 end from t2;
select case when len(f1) = (512 * 1024) then 1 when not (len(f1) = (512 * 1024)) then 0 end from t2;
select case when count(*) = 3 then 1 when not (count(*) = 3) then 0 end from t2;
select case when len(f1) = (512 * 1024) then 1 when not (len(f1) = (512 * 1024)) then 0 end from t2;
