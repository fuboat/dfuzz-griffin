create table t1 (c1 int not null, c2 float not null, c3 char(255) not null) engine archive;
select c1, c3 from t1 order by c2;
select c1, c3 from t1 order by c2;
