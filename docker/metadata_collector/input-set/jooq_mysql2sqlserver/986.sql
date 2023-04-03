select EVENT_CATALOG, EVENT_SCHEMA, EVENT_NAME, DEFINER, EVENT_BODY, EVENT_DEFINITION, EVENT_TYPE, EXECUTE_AT, INTERVAL_VALUE, INTERVAL_FIELD, STATUS, ON_COMPLETION, EVENT_COMMENT from INFORMATION_SCHEMA.EVENTS order by EVENT_SCHEMA, EVENT_NAME;
create table t1 (f1 int not null, f2 char(1), primary key (f1)) engine InnoDB;
insert into t1 values (1, 'a'), (2, 'a'), (3, 'a');
select * from t1;
update t1 set f2 = 'c' where f1 > 2;
select * from t1;
drop table t1;
