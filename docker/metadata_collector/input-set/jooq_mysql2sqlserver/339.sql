delete from t1 where (c1 = '08/01/17' and c2 is null);
insert into t1 values ('1971-01-01 00:00:01', '1980-01-01 00:00:01', '2009-01-01', '2009-01-02'), ('1990-01-01 00:00:01', '2000-01-01 00:00:01', '2009-01-03', '2009-01-04'), ('2038-01-09 03:14:07', '2038-01-09 03:14:07', '2009-01-05', '2009-01-06');
select top 2 * from t1 where c1 between '0000-00-00' and '2010-00-01 00:00:00' order by c1 desc;
select top 2 * from t1 where c2 between '1971-01-01 00:00:01' and '2010-10-00 00:00:00' order by c2 desc;
drop table t1;
