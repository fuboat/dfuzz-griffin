select  
  subq_0.c4 as c0, 
  subq_0.c5 as c1
from 
  (select  
        ref_2.student_id2 as c0, 
        ref_1.ttt as c1, 
        (select ttt from students3)
           as c2, 
        ref_1.xxxxxxxx as c3, 
        (select student_id2 from students)
           as c4, 
        ref_1.ttt as c5, 
        ref_1.student_id4 as c6
      from 
        students3 as ref_0
          right join students3 as ref_1
            right join students as ref_2
            on (ref_1.ttt MOD
-- 1516266761
 ref_1.xxxxxxxx)
          on ((ref_2.student_id is not NULL) 
              and (ref_1.ttt *
-- 2077486715
 ref_1.xxxxxxxx))
      where ref_0.ttt ||
-- 1215828993
 56) as subq_0
where subq_0.c3 LIKE
-- 1841585795
 VALUES
-- 103827878
(
    subq_0.c3)