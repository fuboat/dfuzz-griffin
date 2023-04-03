create table t1 (a varchar(200));
insert into t1 values ('Procedure Executed.');
create procedure testProc as begin begin select * from t1; end; end;;
create procedure testProc1 as begin begin select * from t1; end; end;;
exec testProc1 ;
drop table t1;
