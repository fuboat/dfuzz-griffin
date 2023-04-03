select case when charindex('materialization', @@optimizer_switch) > 0 then 1 when not (charindex('materialization', @@optimizer_switch) > 0) then 0 end;
