create table t1 (a int not null, b other, primary key (a));
insert into t1 values (321, 100000);
insert into t1 values (111, 110000);
insert into t1 values (444, 120000);
insert into t1 values (222, 130000);
select max(a), max(case when b < 12345 then a end), b from t1;
