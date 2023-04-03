create table T1 (a int not null, b other, primary key (a));
create table T3 (k other, v other);
select * from (select a, b from t1) [alias_96439140] left outer join t3 on a is null;
