create table table1_no_encryption (pk int identity(1, 1) not null, ts datetime2 null, b varbinary(max), primary key (pk)) engine MyISAM;
insert into table1_no_encryption values (null, current_timestamp, 'data_no_encryption');
insert into table1_no_encryption select null, current_timestamp, b from table1_no_encryption;
insert into table1_no_encryption select null, current_timestamp, b from table1_no_encryption;
insert into table1_no_encryption select null, current_timestamp, b from table1_no_encryption;
select count(*) from table1_no_encryption;
