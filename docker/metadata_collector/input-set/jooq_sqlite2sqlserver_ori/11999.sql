create table t1 (x int not null, y varbinary(max), primary key (x));
insert into t1 values (1, 'abc');
insert into t1 values (2, 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ01234356789');
insert into t1 values (3, 0x626C6F62);
insert into t1 values (4, 0x000102030405060708090A0B0C0D0E0F101112131415161718191A1B1C1D1E1F2021222324);
select count(*) from t1;
