create table test_tab (a int not null, b text, c datetimeoffset default current_timestamp, d bigint default 999, e int identity(1, 1) not null, primary key (a));
