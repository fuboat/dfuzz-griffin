create table t1 (a other, e other, f other, g UNIQUE, h UNIQUE);
create view t2(k) as select e from t1 where (g = 'abc' or h between 10 and f);
