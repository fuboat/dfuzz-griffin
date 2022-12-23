select  
  subq_0.c0 as c0
from 
  (select  
        ref_1.student_id3 as c0, 
        22 as c1, 
        ref_1.student_id as c2, 
        ref_2.student_id as c3, 
        ref_2.student_id3 as c4, 
        ref_0.ttt as c5, 
        (select student_id4 from students3)
           as c6, 
        (select student_id from students)
           as c7
      from 
        students3 as ref_0
          right join students as ref_1
            inner join students as ref_2
            on ((ref_2.student_id <
-- 1172755590
 ref_2.student_id3) 
                or ((select xxxxxxxx from students3)
                     OR
-- 1051858969
 ref_2.student_id3))
          on (ref_0.student_id4 = ref_2.student_id )
      where (1=1)) as subq_0
where subq_0.c5 &
-- 1548233367
 VALUES
-- 2086888837
(
    subq_0.c6)