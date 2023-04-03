create table t (a int);
insert into t values (1);
update t set a = 2;
create trigger trg_before on t for delete as for each row begin  set @test = 'incorrect'; end;;
create trigger trg_after on t after delete as for each row begin  set @test = 'incorrect'; end;;
select @test from t;
drop table t;
