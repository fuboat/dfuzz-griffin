create table mysqltest2.t2 (id int);
drop database mysqltest2;
delete from mysql.user where user like [mysqltest%];
delete from mysql.db where user like [mysqltest%];
delete from mysql.columns_priv where user like [mysqltest%];
create global temporary table tmptbl504451f4258$1 (id int not null) engine MEMORY;
