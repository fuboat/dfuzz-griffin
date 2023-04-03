select case when @@sql_mode like '%strict%' then 1 when not (@@sql_mode like '%strict%') then 0 end;
select case when @@sql_mode like '%strict%' then 1 when not (@@sql_mode like '%strict%') then 0 end;
