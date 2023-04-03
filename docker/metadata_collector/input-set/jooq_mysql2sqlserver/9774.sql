select @@datadir;
select case when count(*) = 0 then 1 when not (count(*) = 0) then 0 end from mysql.component where component_urn like '%component_test_pfs_resource_group';
