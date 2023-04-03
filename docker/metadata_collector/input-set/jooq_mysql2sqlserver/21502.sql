select case when coalesce(@file, '') not like '%\nde_DE.iso88591\n%' then 1 when not (coalesce(@file, '') not like '%\nde_DE.iso88591\n%') then 0 end;
