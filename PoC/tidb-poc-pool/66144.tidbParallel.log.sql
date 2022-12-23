select  
  subq_0.c4 as c0, 
  ref_0.ttt as c1
from 
  students3 as ref_0
    left join (select  
          ref_1.student_id as c0, 
          ref_1.student_id3 as c1, 
          ref_1.student_id as c2, 
          ref_1.student_id as c3, 
          (select xxxxxxxx from students3)
             as c4, 
          ref_1.student_id3 as c5, 
          coalesce(ref_1.student_id2,
            (select student_id4 from students3)
              ) as c6, 
          ref_1.student_id2 as c7, 
          ref_1.student_id3 as c8, 
          ref_1.student_id2 as c9, 
          ref_1.student_id2 as c10
        from 
          students as ref_1
        where (1=1)) as subq_0
    on (subq_0.c4 ^
-- 404726037
 subq_0.c4)
where VALUES
-- 1034363341
(
    subq_0.c4) %
-- 1103162496
 subq_0.c8