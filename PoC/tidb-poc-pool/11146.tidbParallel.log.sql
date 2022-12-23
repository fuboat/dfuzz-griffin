select  
  subq_0.c1 as c0, 
  subq_0.c1 as c1
from 
  (select  
        ref_0.ttt as c0, 
        ref_1.student_id4 as c1, 
        ref_2.xxxxxxxx as c2, 
        ref_1.xxxxxxxx as c3, 
        ref_2.student_id4 as c4, 
        ref_0.ttt as c5, 
        ref_0.ttt as c6, 
        ref_1.student_id4 as c7, 
        99 as c8
      from 
        students3 as ref_0
          left join students3 as ref_1
            inner join students3 as ref_2
            on ((select student_id4 from students3)
                   is not NULL)
          on (ref_0.student_id4 &&
-- 1469834481
 ref_0.xxxxxxxx)
      where ref_0.student_id4 is not NULL) as subq_0
where VALUES
-- 883401305
(
    subq_0.c2) <=
-- 707900973
 subq_0.c1