select case when count(*) >= 0 then 1 when not (count(*) >= 0) then 0 end ok from pg_backend_memory_contexts;
select case when count(*) >= 0 then 1 when not (count(*) >= 0) then 0 end ok from pg_shmem_allocations;
