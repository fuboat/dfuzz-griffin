create table t1 (f1 int not null, primary key (f1)) engine InnoDB;
select case when count(*) = 2 then 1 when not (count(*) = 2) then 0 end from t1;
