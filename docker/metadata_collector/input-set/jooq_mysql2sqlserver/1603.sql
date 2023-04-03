create table testdb_wl5522.t1 (col1 bit, col2 bit, col3 tinyint, col4 smallint, col5 int, col6 int, col7 bigint, col8 float, col9 float, col10 varchar(20) character set utf8, col11 text character set binary, col12 varchar(1), col13 text character set latin1 collate latin1_general_cs, col14 char(20), col15 varbinary(400), col16 binary(40), col17 varbinary(max), col18 int not null, col19 date, col20 datetime2, col21 datetime2, col22 time, col23 smallint, primary key (col18), constraint [t1_col12_chk] check (col12 in ('a', 'b', 'c'))) engine Innodb;
create index idx1 on testdb_wl5522.t1(col18);
create unique index idx2 on testdb_wl5522.t1(col12);
create unique index idx3 on testdb_wl5522.t1(col8);
insert into testdb_wl5522.t1 values (1, 1, -128, 32767, -8388608, 2147483647, -9223372036854775808, 92233720368.222, -92233720368.222, 'aaa', 'aaaaaaaaaa', 'b', 'bbbbb', 'ccccc', replicate('d', 40), replicate('d', 40), replicate('d', 40), 1, '1000-01-01', '3000-12-31 23:59:59.99', '1990-01-01 00:00:01.00', '01:59:59.00', '1901');
insert into testdb_wl5522.t1 values (null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 3, null, null, null, null, null);
select count(*) from testdb_wl5522.t1;
select count(*) from testdb_wl5522.t1;
