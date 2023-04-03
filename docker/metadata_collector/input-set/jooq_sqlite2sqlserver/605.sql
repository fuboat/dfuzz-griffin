create table t1 (id int null, name text, primary key (id));
insert into t1 values (1, 'john');
insert into t1 values (2, 'james');
insert into t1 values (3, 'jingle');
insert into t1 values (4, 'himer');
insert into t1 values (5, 'smith');
create view v2 as with t4(Name) as (select [v].[c1] from (values ('A'), ('B')) [v] ([c1])) select Name Name from t4;
create view v3 as with t4(Att, Val, Act) as (select [v].[c1], [v].[c2], [v].[c3] from (values ('C', 'D', 'E'), ('F', 'G', 'H')) [v] ([c1], [c2], [c3])) select D.Id Id, P.Name Protocol, T.Att Att, T.Val Val, T.Act Act from t1 D cross join v2 P cross join t4 T;
select * from v3;
