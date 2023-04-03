create table t1 (a int not null, b TEXT, c real, d TEXT, e TEXT, primary key (a));
create table t2 (a int not null, b TEXT not null, c real, d TEXT, e TEXT, primary key (a, b));
create unique index t2c on t2(c);
create unique index t2d on t2(d);
create unique index t2e on t2(e);
