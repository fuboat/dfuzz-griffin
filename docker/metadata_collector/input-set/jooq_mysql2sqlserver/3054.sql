create database track;
use track;
create table [visits_events] ([event_id] bigint not null default '0', [visit_id] bigint not null default '0', [timestamp] datetime2 not null default current_timestamp, [src] varchar(64) not null default '', [data] varchar(255) not null default '', [visits_events_id] bigint identity(1, 1) not null, primary key ([visits_events_id])) engine MyISAM auto_increment 33900731 default charset latin1; create index [event_id] on [visits_events]([event_id]); create index [visit_id] on [visits_events]([visit_id]); create index [data] on [visits_events]([data]);;
use track;
select * from visits_events;
