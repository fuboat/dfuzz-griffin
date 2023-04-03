select current_timestamp;
select current_timestamp;
create table t1 (a datetime2 not null default current_timestamp, b datetime2(1) not null default current_timestamp, c datetime2(2) not null default current_timestamp, d datetime2(3) not null default current_timestamp, e datetime2(4) not null default current_timestamp, f datetime2(5) not null default current_timestamp, g datetime2(6) not null default current_timestamp, h datetime2 default current_timestamp, i datetime2(1) default current_timestamp, j datetime2(2) default current_timestamp, k datetime2(3) default current_timestamp, l datetime2(4) default current_timestamp, m datetime2(5) default current_timestamp, n datetime2(6) default current_timestamp, o int);
insert into t1 (o) values (1);
select current_timestamp;
update t1 set o = 2;
