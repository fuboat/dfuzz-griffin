select  
  subq_0.c2 as c0, 
  subq_0.c2 as c1, 
  subq_0.c1 as c2, 
  subq_0.c5 as c3, 
  subq_0.c6 as c4
from 
  (select  
        ref_2.ttt as c0, 
        ref_2.xxxxxxxx as c1, 
        ref_2.ttt as c2, 
        ref_3.student_id2 as c3, 
        (select student_id3 from students)
           as c4, 
        ref_3.student_id2 as c5, 
        ref_0.student_id2 as c6
      from 
        students as ref_0
              inner join students as ref_1
              on (ref_0.student_id = ref_1.student_id )
            left join students3 as ref_2
            on (ref_2.ttt <
-- 2045165483
 ref_2.xxxxxxxx)
          left join students as ref_3
          on (ref_2.ttt OR
-- 532041598
 ref_3.student_id2)
      where VALUES
-- 691531229
(
          ref_2.xxxxxxxx) <>
-- 2026816104
 ref_2.xxxxxxxx) as subq_0
where (subq_0.c1 <=
-- 976112927
 subq_0.c5) 
  and (subq_0.c2 =
-- 2110122439
 subq_0.c1)