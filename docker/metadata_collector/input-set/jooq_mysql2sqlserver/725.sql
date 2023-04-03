select * from performance_schema.setup_consumers where name = 'events_waits_current';
select * from performance_schema.setup_consumers where enabled = 'YES';
select * from performance_schema.setup_consumers where enabled = 'NO';
update performance_schema.setup_consumers set enabled = 'YES';
