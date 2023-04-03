create table t1 (a varchar(10) character set utf8);
create procedure p1 as begin  declare @v_id int;begin set @v_id = 2017; insert into test.t1 select (cast(v_id as varchar(max)) + '오'); end; end;;
select * from t1;
select * from t1;
drop procedure p1;
drop table t1;
