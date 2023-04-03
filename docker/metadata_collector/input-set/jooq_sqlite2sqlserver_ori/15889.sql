create table t1 (a int not null, b other, c real, d other, e other, primary key (a));
create table t2 (a int not null, b other not null, c real, d other, e other, primary key (a, b));
create unique index t2c on t2(c);
create unique index t2d on t2(d);
create unique index t2e on t2(e);
