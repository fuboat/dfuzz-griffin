create table t2 (a other not null, b other not null, c real, d other, e other, primary key (a, b));
create unique index t2c on t2(c);
