update performance_schema.setup_consumers set enabled = 'YES' where name = 'events_stages_history';
update performance_schema.setup_consumers set enabled = 'YES' where name = 'events_stages_current';
