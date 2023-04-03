create table t1 (a UNIQUE);
create table t2 (a NOT null, unique (a));
create table t3 (a UNIQUE not null);
create table t4 (a NOT null);
create unique index t4a on t4(a);
create table t7 (a NOT null, primary key (a));
create table t10 (a UNIQUE not null, primary key (a));
