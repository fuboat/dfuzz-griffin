create table t2 (a TEXT not null, b TEXT not null, c real, d TEXT, e TEXT, primary key (a, b));
create unique index t2c on t2(c);
