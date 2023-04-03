create table t1 (aa other, bb other);
create index t1x1 on t1(abs(aa), abs(bb));
insert into t1 values (-2, -3), (2, -3), (-2, 3), (2, 3);
select * from t1 where (((abs(aa) = 1 and 1 = 2) or abs(aa) = 2) and abs(bb) = 3) order by 1, 2;
