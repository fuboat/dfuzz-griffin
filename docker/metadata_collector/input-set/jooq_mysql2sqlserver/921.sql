create table t2 (f1 int identity(1, 1) not null, f2 int, primary key (f1));
create table x1 (f1 int) engine MyISAM;
create table x2 (f1 int identity(1, 1) not null, f2 int, primary key (f1)) engine MyISAM;
insert into x1 values (1), (2), (3), (4), (5), (6), (7), (8), (9), (10);
insert into x2 (f2) values (1), (2), (3), (4), (5), (6), (7), (8), (9), (10);
select case when count(*) = 10 then 1 when not (count(*) = 10) then 0 end from x1;
select case when count(*) = 10000 then 1 when not (count(*) = 10000) then 0 end from t2;
select case when count(*) = 10 then 1 when not (count(*) = 10) then 0 end from x2;
select case when count(*) = 10000 then 1 when not (count(*) = 10000) then 0 end from t2;
