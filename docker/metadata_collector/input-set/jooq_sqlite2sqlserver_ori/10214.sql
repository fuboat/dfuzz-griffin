create table t0 (c0 other);
create view v0(c0) as select lower(cast('1e500' as text)) from t0;
insert into t0 (c0) values (null);
select lower('1e500') from t0 where rowid not in (0, 0, lower('1e500'));
select lower('1e500') from t0 where rowid <> lower('1e500');
