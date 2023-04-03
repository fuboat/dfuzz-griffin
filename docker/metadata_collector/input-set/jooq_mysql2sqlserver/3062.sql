drop procedure if exists p1;
create procedure p1 @a varchar(255) character set sjis as begin  insert into t1 values (a); end;;
drop procedure p1;
create table t1 (a int);
select * from t1;
select * from t1;
drop table t1;
