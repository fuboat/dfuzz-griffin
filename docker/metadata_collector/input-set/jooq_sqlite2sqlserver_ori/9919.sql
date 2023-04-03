with abc as (select 1234), xyz(a) as (select * from abc) select * from xyz one, xyz two, (select * from xyz union all select * from xyz) [alias_46638346];
