select  
  subq_1.c1 as c0
from 
  (select  
        subq_0.c1 as c0, 
        subq_0.c0 as c1, 
        subq_0.c0 as c2, 
        case when EXISTS (
            select  
                subq_0.c0 as c0, 
                (select student_id from students)
                   as c1, 
                subq_0.c1 as c2, 
                ref_1.student_id4 as c3, 
                subq_0.c1 as c4
              from 
                students3 as ref_1
              where (select student_id from students)
                   |
-- 1594741107
 ref_1.xxxxxxxx) then 58 else 58 end
           as c3
      from 
        (select  
              100 as c0, 
              (select student_id from students)
                 as c1
            from 
              students as ref_0
            where (null ||
-- 772450050
 (select xxxxxxxx from students3)
                  ) 
              or (ref_0.student_id3 !=
-- 1057295105
 null)) as subq_0
      where MBRTouches
-- 1375686719
(
          subq_0.c0,
          (select student_id4 from students3)
            ) OR
-- 1981196130
 subq_0.c0) as subq_1
where ceiling
-- 741454715
(
    subq_1.c0) *
-- 2062745423
 subq_1.c1