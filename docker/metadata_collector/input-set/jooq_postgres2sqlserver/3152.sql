begin try drop table test_nowait end try begin catch if error_number() != 3701 throw; end catch;
create table test_nowait (id int not null, value int not null, primary key (id));
with x(x) as (select 1 union all select (x + 1) from x where x < 2) insert into test_nowait select x, x from (select x from x) x;
drop table test_nowait;
