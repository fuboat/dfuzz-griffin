create table t1 (a numeric);
insert into t1 values ('-9223372036854775808');
delete from t1;
insert into t1 values ('-9223372036854775809');
insert into t1 values ('-9223372036854776832');
insert into t1 values ('-9223372036854776833');
insert into t1 values ('9223372036854775807');
insert into t1 values ('9223372036854775808');
