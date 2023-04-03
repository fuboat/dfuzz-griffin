create table t1 (c1 other);
insert into t1 values ('abcd');
select case when max(((c1) collate nocase)) in (select 'aBCd') then 1 when not (max(((c1) collate nocase)) in (select 'aBCd')) then 0 end from t1;
