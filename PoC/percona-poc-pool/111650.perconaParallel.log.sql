select  
  subq_1.c5 as c0
from 
  (select  
        ST_MPolyFromText
-- 2035340796
(
          (select ttt from students3)
            ,
          case when EXISTS (
              select  
                  ref_1.ttt as c0, 
                  ref_1.ttt as c1, 
                  subq_0.c0 as c2, 
                  subq_0.c0 as c3, 
                  ref_1.xxxxxxxx as c4, 
                  subq_0.c0 as c5, 
                  (select student_id4 from students3)
                     as c6, 
                  ref_1.ttt as c7
                from 
                  students3 as ref_1
                where (ref_1.xxxxxxxx >=
-- 1594115933
 ref_1.xxxxxxxx) 
                  and (subq_0.c0 is not NULL)) then null else null end
            ) as c0, 
        subq_0.c0 as c1, 
        subq_0.c0 as c2, 
        subq_0.c0 as c3, 
        subq_0.c0 as c4, 
        14 as c5, 
        subq_0.c0 as c6, 
        subq_0.c0 as c7, 
        48 as c8, 
        subq_0.c0 as c9, 
        subq_0.c0 as c10, 
        subq_0.c0 as c11
      from 
        (select  
              (select student_id3 from students)
                 as c0
            from 
              students3 as ref_0
            where ref_0.xxxxxxxx <>
-- 253076613
 ref_0.xxxxxxxx) as subq_0
      where (null %
-- 915593852
 subq_0.c0) 
        and ((null =
-- 481360358
 null) 
          or ((select xxxxxxxx from students3)
               >=
-- 1594115933
 null))) as subq_1
where 50 /
-- 318309190
 DATE
-- 1491913440
(
    null)