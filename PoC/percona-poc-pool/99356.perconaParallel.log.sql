select  
  (select ttt from students3)
     as c0
from 
  (select  
        MBRTouches
-- 831461446
(
          (select ttt from students3)
            ,
          case when EXISTS (
              select  
                  ref_1.student_id3 as c0, 
                  subq_0.c0 as c1, 
                  ref_1.student_id2 as c2, 
                  ref_1.student_id3 as c3, 
                  subq_0.c0 as c4, 
                  subq_0.c0 as c5, 
                  subq_0.c0 as c6, 
                  ref_1.student_id as c7, 
                  ref_1.student_id2 as c8
                from 
                  students as ref_1
                where (select xxxxxxxx from students3)
                     OR
-- 821258126
 null) then (select ttt from students3)
               else (select ttt from students3)
               end
            ) as c0, 
        subq_0.c0 as c1, 
        subq_0.c0 as c2
      from 
        (select  
              (select student_id from students)
                 as c0
            from 
              students3 as ref_0
            where ref_0.student_id4 <=
-- 1756700253
 ref_0.xxxxxxxx) as subq_0
      where GTID_SUBTRACT
-- 1080300100
(
          ST_LineStringFromText
-- 1496207672
(
            subq_0.c0,
            subq_0.c0),
          (select xxxxxxxx from students3)
            ) <
-- 1951366989
 coalesce(null,
          (select ttt from students3)
            )) as subq_1
where null &&
-- 254353544
 coalesce(subq_1.c2,
    subq_1.c1)