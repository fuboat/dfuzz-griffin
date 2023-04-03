select (2 * (1 + (round((rand() * 100), 0) % 31)));
select (2 * (1 + (round((rand() * 100), 0) % 31)));
select substring((lower(convert(varchar(32), hashbytes('MD5', cast(rand() as varchar(max))), 2)) + lower(convert(varchar(32), hashbytes('MD5', cast(rand() as varchar(max))), 2))), 1, 22);
select substring((lower(convert(varchar(32), hashbytes('MD5', cast(rand() as varchar(max))), 2)) + lower(convert(varchar(32), hashbytes('MD5', cast(rand() as varchar(max))), 2))), 1, 48);
select floor(((rand() * 10000000000) % 2147483648));
