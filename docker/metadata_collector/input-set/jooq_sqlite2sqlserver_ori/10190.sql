create table [t a] (["cb"] other);
insert into [t a] (["cb"]) values (1);
select ["cb"] from [t a];
select * from [t a];
select [t a].* from [t a];
create table t1 (a other);
insert into t1 values (2);
select * from [t a], t1;
