create table t1 (x other, y UNIQUE);
insert into t1 values (1, 2);
create table t2 (z other);
delete from t1;
insert into t2 select x from t1;
insert into t2 values ('hi');
