delete from mysql.innodb_index_stats;
select case when @@GLOBAL.innodb_force_recovery < 2 then 1 when not (@@GLOBAL.innodb_force_recovery < 2) then 0 end [have background defragmentation];
create global temporary table t (a int not null, c char(255) not null, primary key (a)) engine InnoDB;
select * from mysql.innodb_index_stats;
