create table t1 (a int not null, b other, c other, primary key (a));
insert into t1 values (0, 544, 846);
insert into t1 values (1, 345, 51);
create table t2 (a int not null, b other, c other, primary key (a));
insert into t2 select * from t1;
create index i2 on t2(c);
select a from t1 where ((b > 45 and c < 356) or b <= 733 or b >= 557 or (b >= 614 and c < 251)) order by b;
select a from t2 where ((b > 45 and c < 356) or b <= 733 or b >= 557 or (b >= 614 and c < 251)) order by b;
