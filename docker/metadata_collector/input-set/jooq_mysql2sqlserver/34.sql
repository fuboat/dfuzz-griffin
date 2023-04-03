update performance_schema.setup_instruments set enabled = 'yes';
update performance_schema.setup_consumers set enabled = 'yes';
create table t1 (a int identity(1, 1) not null, b varchar(255)) engine InnoDB;
insert into t1 select null, replicate('b', 255);
select (@final_count - @init_count);
drop table t1;
