create table t_row (a varchar(100)) engine InnoDB;
alter table t_row add b int;
create trigger trig_row on t_row for insert as for each row begin  insert into t_stmt values (1); end;;
create index i on t_row(a);
drop table t_row;
