select case when charindex('materialization=on', @@optimizer_switch) > 0 then 1 when not (charindex('materialization=on', @@optimizer_switch) > 0) then 0 end;
