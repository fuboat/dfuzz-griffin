create table t6 (g TEXT, h TEXT);
create table t3_a (k TEXT, v TEXT);
create table t3_b (k TEXT, v TEXT);
create view t3 as select * from t3_a union all select * from t3_b;
insert into t5 (e, f) values (500000, 'orange');
insert into t4 (c, d) values (300000, 'blue'), (400, 'green'), (8000, 'grey');
insert into t1 (a, b) values (300000, 'purple');
insert into t3_a values (300000, 'yellow'), (500, 'pink'), (8000, 'red');
insert into t6 default values;
