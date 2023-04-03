select case when charindex('index_condition_pushdown', @@optimizer_switch) > 0 then 1 when not (charindex('index_condition_pushdown', @@optimizer_switch) > 0) then 0 end;
