begin try drop table pq_pipeline_demo end try begin catch if error_number() != 3701 throw; end catch;
select itemno from pq_pipeline_demo;
