select  
  subq_0.c2 as c0, 
  subq_0.c1 as c1
from 
  (select  
        (select student_id from students)
           as c0, 
        ref_2.xxxxxxxx as c1, 
        ref_1.student_id2 as c2
      from 
        students3 as ref_0
          right join students as ref_1
            inner join students3 as ref_2
              right join students as ref_3
              on ((select student_id from students)
                     &
-- 1780695788
 ref_2.ttt)
            on (ref_1.student_id2 = ref_3.student_id )
          on (ref_3.student_id is NULL)
      where VALUES
-- 1424415507
(
          ref_3.student_id) =
-- 1797073940
 ref_2.xxxxxxxx) as subq_0
where (subq_0.c1 &&
-- 160051528
 subq_0.c1) 
  or (null <>
-- 1642548899
 (select ttt from students3)
      )