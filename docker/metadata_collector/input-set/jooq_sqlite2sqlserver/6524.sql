create table t1 (c int not null, d TEXT, primary key (c));
insert into t1 (c, d) values (1, 2);
alter table t1 add e TEXT;
