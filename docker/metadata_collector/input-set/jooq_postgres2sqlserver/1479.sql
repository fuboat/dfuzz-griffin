begin try drop table pq_pipeline_tst end try begin catch if error_number() != 3701 throw; end catch;
create table pq_pipeline_tst (id int);
select * from pq_pipeline_tst;
