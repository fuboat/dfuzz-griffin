select case when 'Waiting on empty queue' = 'Updating' then 1 when not ('Waiting on empty queue' = 'Updating') then 0 end;
select case when 'init' = 'Updating' then 1 when not ('init' = 'Updating') then 0 end;
select case when 'updating' = 'Updating' then 1 when not ('updating' = 'Updating') then 0 end;
select case when 1 <= 1 then 1 when not (1 <= 1) then 0 end;
