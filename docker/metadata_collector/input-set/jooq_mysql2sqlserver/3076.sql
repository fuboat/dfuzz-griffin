create table t1 (a int);
select EVENT_NAME, STATUS, EVENT_DEFINITION from INFORMATION_SCHEMA.EVENTS;
select distinct a from t1;
delete from t1;
select EVENT_NAME, STATUS, EVENT_DEFINITION from INFORMATION_SCHEMA.EVENTS;
drop table t1;
