create table blobs (k int not null, v varbinary(max), primary key (k));
insert into blobs values (3, 42);
insert into blobs values (4, 54.4);
insert into blobs values (5, null);
update blobs set v = '123456789012345678901234567890' where k = 1;
create view v1 as select * from blobs;
create table t1 (a other, b other);
create index i1 on t1(b);
