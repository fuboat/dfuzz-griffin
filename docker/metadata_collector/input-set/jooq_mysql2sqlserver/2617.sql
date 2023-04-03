create table t2 (f1 int not null, primary key (f1));
create table t3 (f1 int not null, primary key (f1));
save transaction event_logging;
drop table t3;
drop table t2;
