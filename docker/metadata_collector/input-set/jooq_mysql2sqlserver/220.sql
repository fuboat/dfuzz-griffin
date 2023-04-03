create table t (f text);
insert into t values (replicate('x', 4096));
insert into t select * from t;
select count(*) from t;
