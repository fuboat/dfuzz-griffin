create table t (a int not null) engine innodb row_format dynamic;
drop table t;
create table t (a int not null) engine innodb row_format compact;
drop table t;
create table t (id int not null, a int not null default 0, b int not null default 0, c int not null default 0, primary key (id)) engine innodb row_format redundant; create index idx on t(a, b, c);;
insert into t values (1, 1, 1, 1);
select * from t;
drop table t;
