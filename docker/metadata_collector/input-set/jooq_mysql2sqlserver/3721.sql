truncate table performance_schema.setup_actors;
insert into performance_schema.setup_actors values ('localhost', 'user1', '%', 'YES', 'YES');
insert into performance_schema.setup_actors values ('localhost', 'user2', '%', 'YES', 'NO');
insert into performance_schema.setup_actors values ('localhost', 'user3', '%', 'NO', 'YES');
insert into performance_schema.setup_actors values ('localhost', 'user4', '%', 'NO', 'NO');
update performance_schema.setup_actors set HISTORY = 'YES' where USER in ('user2', 'user4');
truncate table performance_schema.setup_actors;
insert into performance_schema.setup_actors values ('%', '%', '%', 'YES', 'YES');
select * from performance_schema.setup_actors;
