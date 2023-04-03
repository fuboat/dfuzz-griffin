create table t1 (A1 int not null, A2 int not null, A3 int not null, A4 int not null, primary key (A1));
create table t2 (B1 int not null, B2 int not null, B3 int not null, B4 int not null, primary key (B1));
select (select string_agg(case when a1 = 1 then 'A' else 'B' end, ',') from t2), t1.* from t1;
