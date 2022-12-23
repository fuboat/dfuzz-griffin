select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  71 as c2
from 
  (select  
        ref_1.xxxxxxxx as c0, 
        ref_2.ttt as c1
      from 
        students as ref_0
          left join students3 as ref_1
            left join students3 as ref_2
            on ((ref_1.xxxxxxxx is NULL) 
                and (ref_1.ttt MOD
-- 2145683577
 ref_1.xxxxxxxx))
          on (ref_0.student_id = ref_1.student_id4 )
      where ceiling
-- 927310246
(
          VALUES
-- 926106506
(
            ref_2.student_id4)) LIKE
-- 822335302
 ref_0.student_id) as subq_0
where subq_0.c1 is not NULL