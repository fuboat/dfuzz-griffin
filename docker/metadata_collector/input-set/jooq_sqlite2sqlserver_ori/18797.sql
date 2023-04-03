create table elephant (name varchar(32), color varchar(16), age int, unique (name, color));
select name from sqlite_master where type = 'table';
