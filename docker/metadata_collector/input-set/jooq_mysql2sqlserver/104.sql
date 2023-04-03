create table t1 ([id] int not null, [group] int not null default 1, [a\\b] int not null default 2, [a\\] bigint, [name] varchar(32) default 'name', primary key ([id])) default charset latin1;
insert into t1 (id, name) values (1, 'foo');
insert into t1 (id, name) values (2, 'fee');
drop table t1;
