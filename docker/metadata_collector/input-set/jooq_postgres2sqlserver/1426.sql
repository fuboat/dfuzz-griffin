create table range_part2 (a int not null, b int not null, check (a = 1), check ((b >= 10 and b < 18)));
