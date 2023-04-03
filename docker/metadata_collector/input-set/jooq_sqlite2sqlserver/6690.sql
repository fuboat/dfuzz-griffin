create table T1 (a int not null, b TEXT, primary key (a));
create table T3 (k TEXT, v TEXT);
select * from (select a, b from t1) [alias_96439140] left outer join t3 on a is null;
