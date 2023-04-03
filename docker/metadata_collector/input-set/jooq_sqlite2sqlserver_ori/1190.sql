create table t1 (a int not null, b other, primary key (a));
insert into t1 values (0, null);
create table t2 (x UNIQUE);
