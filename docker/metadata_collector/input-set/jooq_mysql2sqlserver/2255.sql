use db;
create table t (a text);
insert into t values ('{"foo":"bar"}');
select * from t, openjson(t.a, '$') with (f varchar(20) '$.foo') jt;
drop database db;
use test;
