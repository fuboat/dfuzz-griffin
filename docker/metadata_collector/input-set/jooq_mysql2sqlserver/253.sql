begin try drop table t1 end try begin catch if error_number() != 3701 throw; end catch;
create table t1 (c1 char(255), c2 char(255), c3 char(255), c4 char(255), c5 char(255));
insert into t1 values (replicate('a', 255), replicate('a', 255), replicate('a', 255), replicate('a', 255), replicate('a', 255));
insert into t1 values (replicate('a', 255), replicate('a', 255), replicate('a', 255), replicate('a', 255), replicate('a', 255));
update t1 set c1 = replicate('b', 255);
insert into t1 values (replicate('a', 255), replicate('a', 255), replicate('a', 255), replicate('a', 255), replicate('a', 255));
drop table t1;
