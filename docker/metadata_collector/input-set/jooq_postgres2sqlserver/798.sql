create table committs_test (id int identity(1, 1) not null, ts datetimeoffset default current_timestamp);
insert into committs_test default values;
insert into committs_test default values;
insert into committs_test default values;
drop table committs_test;
