create table t1 (skey tinyint identity(1, 1) not null, sval char(20), primary key (skey)) engine heap;
insert into t1 values (null, [hello]);
insert into t1 values (null, [hey]);
select * from t1;
select _rowid, t1._rowid, skey, sval from t1;
drop table t1;
