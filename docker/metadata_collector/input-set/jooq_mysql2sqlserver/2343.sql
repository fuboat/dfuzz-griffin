use test;
create table log_slow_admin_statements (i int identity(1, 1) not null, j varchar(255), primary key (i)) engine InnoDB;
insert into log_slow_admin_statements (j) values (replicate('A', 255));
truncate table mysql.slow_log;
select @@GLOBAL.log_slow_admin_statements;
select @@GLOBAL.log_slow_admin_statements;
