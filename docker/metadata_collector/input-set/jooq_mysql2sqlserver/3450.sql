create table t1 (id int identity(1, 1) not null, data varchar(32), virt as 1, primary key (id)) engine innodb default charset utf8mb4; create index virt on t1(virt);;
insert into t1 (data) values ('broken');
update t1 set data = 'more broken';
