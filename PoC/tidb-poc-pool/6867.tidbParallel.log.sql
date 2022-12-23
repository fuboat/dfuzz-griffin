select  
  subq_0.c3 as c0, 
  73 as c1, 
  subq_0.c2 as c2
from 
  (select  
        ref_2.ttt as c0, 
        nullif(ref_2.student_id4,
          ref_0.student_id4) as c1, 
        ref_1.xxxxxxxx as c2, 
        ref_1.ttt as c3
      from 
        students3 as ref_0
          right join students3 as ref_1
            right join students3 as ref_2
            on (ref_1.student_id4 %
-- 1735477699
 ref_2.ttt)
          on ((ref_2.student_id4 >=
-- 1256437032
 ref_1.ttt) 
              or (ref_1.ttt %
-- 1058371774
 55))
      where null &
-- 613418791
 ref_2.student_id4) as subq_0
where case when VALUES
-- 529950122
(
        subq_0.c1) <
-- 642527007
 subq_0.c2 then subq_0.c0 else subq_0.c0 end
     >
-- 1228015056
 subq_0.c3