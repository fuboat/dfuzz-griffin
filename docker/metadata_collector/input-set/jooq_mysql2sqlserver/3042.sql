create table t2 (id bigint identity(1, 1) not null, data varchar(30) not null, status tinyint not null, primary key (id)) engine MyISAM;
create table t3 (id bigint identity(1, 1) not null, t1id bigint not null, flag tinyint not null default 0, status tinyint not null default 0, primary key (id)) engine MyISAM;
insert into t2 (data, status) values ('1', 4);
insert into t2 (data, status) values ('2', 4);
