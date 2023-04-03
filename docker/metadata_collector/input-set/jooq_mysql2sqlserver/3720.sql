truncate table performance_schema.setup_actors;
insert into performance_schema.setup_actors values ('localhost', 'user1', '%', 'YES', 'YES');
insert into performance_schema.setup_actors values ('localhost', 'user2', '%', 'NO', 'NO');
update performance_schema.setup_actors set ENABLED = 'YES' where USER = 'user2';
insert into performance_schema.setup_actors values ('localhost', '%', '%', 'NO', 'NO');
insert into performance_schema.setup_actors values ('%', '%', '%', 'YES', 'YES');
truncate table performance_schema.setup_actors;
insert into performance_schema.setup_actors values ('%', '%', '%', 'YES', 'YES');
select * from performance_schema.setup_actors;
