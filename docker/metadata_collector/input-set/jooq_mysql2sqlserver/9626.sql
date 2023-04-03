select case when @@GLOBAL.replica_parallel_workers <> 0 then 1 when not (@@GLOBAL.replica_parallel_workers <> 0) then 0 end;
