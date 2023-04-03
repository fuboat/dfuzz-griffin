select case when charindex('mrr_cost_based', @@optimizer_switch) > 0 then 1 when not (charindex('mrr_cost_based', @@optimizer_switch) > 0) then 0 end;
select case when charindex('materialization', @@optimizer_switch) > 0 then 1 when not (charindex('materialization', @@optimizer_switch) > 0) then 0 end;
