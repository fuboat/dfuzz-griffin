create table t1 (a other, b other);
create table t2 (c other, d other);
with s(i) as (select [v].[c1] from (values (1)) [v] ([c1]) union all select (i + 1) from s where i < 100) insert into t1 select ((i - 1) / 50), ((i - 1) / 20) from s;
with s(i) as (select [v].[c1] from (values (1)) [v] ([c1]) union all select (i + 1) from s where i < 100) insert into t2 select ((i - 1) / 20), ((i - 1) / 5) from s;
begin try drop table temp.t592690916721053953805701627921227776 end try begin catch if error_number() != 3701 throw; end catch;
begin try drop table temp.t592690916721053953805701627921227776 end try begin catch if error_number() != 3701 throw; end catch;
