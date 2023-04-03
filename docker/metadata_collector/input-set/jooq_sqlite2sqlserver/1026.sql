create table abc (a TEXT, b TEXT, c TEXT);
create table abc3 (a NOT null, b int not null, c TEXT, primary key (b));
create table abc5 (w TEXT, x TEXT not null, y TEXT, z TEXT not null, primary key (x, z));
create table abc6 (rowid text collate rtrim, oid real, _rowid_ varbinary(max));
create table abc4 (a TEXT, b int identity(1, 1) not null, c TEXT, primary key (b));
create view v1 as select * from abc2;
