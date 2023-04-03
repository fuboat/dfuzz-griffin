create table t1 (f1 int identity(1, 1) not null, f2 int, primary key (f1)) engine InnoDB;
create table t2 (f1 varchar(512), unique (f1)) engine InnoDB;
insert into t2 values (replicate('x', 512));
select case when len(f1) = 512 then 1 when not (len(f1) = 512) then 0 end from t2 where f1 = replicate('x', 512);
drop table t1;
drop table t2;
