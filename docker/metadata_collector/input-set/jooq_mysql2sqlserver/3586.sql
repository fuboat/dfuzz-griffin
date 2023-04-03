create table t1 (pk int not null, t datetime2 not null, primary key (pk));
select pk, t, datediff(ss, '1970-01-01 00:00:00', t) from t1;
select pk, t, datediff(ss, '1970-01-01 00:00:00', t) from t1;
drop table t1;
