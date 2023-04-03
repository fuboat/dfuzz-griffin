create table abc (a other, b other, c other);
create table abc3 (a NOT null, b int not null, c other, primary key (b));
create table abc5 (w other, x other not null, y other, z other not null, primary key (x, z));
create table abc6 (rowid text collate rtrim, oid real, _rowid_ varbinary(max));
create table abc4 (a other, b int identity(1, 1) not null, c other, primary key (b));
create view v1 as select * from abc2;
