select  
  subq_0.c0 as c0, 
  subq_0.c5 as c1, 
  subq_0.c5 as c2
from 
  (select  
        ref_1.student_id4 as c0, 
        ref_0.xxxxxxxx as c1, 
        ref_1.ttt as c2, 
        ref_0.student_id4 as c3, 
        ref_0.student_id4 as c4, 
        ref_0.xxxxxxxx as c5, 
        (select student_id3 from students)
           as c6, 
        ref_1.student_id4 as c7, 
        ref_0.ttt as c8, 
        ref_1.xxxxxxxx as c9, 
        ref_1.ttt as c10, 
        ref_0.xxxxxxxx as c11, 
        ref_0.ttt as c12, 
        9 as c13, 
        ref_1.student_id4 as c14, 
        ref_1.ttt as c15
      from 
        students3 as ref_0
          left join students3 as ref_1
          on (ref_1.xxxxxxxx /
-- 964406865
 (select student_id4 from students3)
                )
      where ref_1.xxxxxxxx <
-- 1166334445
 VALUES
-- 844988156
(
          ref_1.xxxxxxxx)) as subq_0
where subq_0.c7 is not NULL