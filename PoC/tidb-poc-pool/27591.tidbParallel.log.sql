select  
  ref_0.ttt as c0, 
  subq_0.c0 as c1
from 
  students3 as ref_0
    left join (select  
            ref_1.student_id3 as c0, 
            ref_1.student_id3 as c1
          from 
            students as ref_1
          where (select ttt from students3)
               ^
-- 1915991275
 (select xxxxxxxx from students3)
              ) as subq_0
      left join (select  
            ref_2.student_id3 as c0, 
            ref_2.student_id2 as c1, 
            ref_2.student_id2 as c2, 
            ref_2.student_id3 as c3, 
            (select xxxxxxxx from students3)
               as c4, 
            ref_2.student_id2 as c5, 
            ref_2.student_id as c6, 
            ref_2.student_id3 as c7, 
            ref_2.student_id2 as c8, 
            ref_2.student_id3 as c9, 
            ref_2.student_id as c10, 
            ref_2.student_id2 as c11, 
            ref_2.student_id as c12, 
            ref_2.student_id as c13
          from 
            students as ref_2
          where (ref_2.student_id3 |
-- 277944539
 ref_2.student_id2) 
            and (null /
-- 2132885249
 ref_2.student_id3)) as subq_1
      on ((select ttt from students3)
             >=
-- 734673185
 subq_0.c0)
    on (ref_0.xxxxxxxx = subq_1.c4 )
where VALUES
-- 1220637267
(
    subq_0.c0) ||
-- 572518150
 subq_1.c11