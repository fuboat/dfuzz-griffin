select case when charindex('semijoin', @@optimizer_switch) > 0 then 1 when not (charindex('semijoin', @@optimizer_switch) > 0) then 0 end;
select case when charindex('materialization', @@optimizer_switch) > 0 then 1 when not (charindex('materialization', @@optimizer_switch) > 0) then 0 end;
select case when charindex('mrr', @@optimizer_switch) > 0 then 1 when not (charindex('mrr', @@optimizer_switch) > 0) then 0 end;
