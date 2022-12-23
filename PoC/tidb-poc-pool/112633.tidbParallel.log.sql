select  
  subq_0.c3 as c0
from 
  (select  
        86 as c0, 
        case when ref_0.xxxxxxxx is not NULL then (select student_id3 from students)
             else (select student_id3 from students)
             end
           as c1, 
        ref_1.xxxxxxxx as c2, 
        ref_2.xxxxxxxx as c3, 
        ref_0.xxxxxxxx as c4
      from 
        students3 as ref_0
            left join students3 as ref_1
            on (ref_0.student_id4 = ref_1.student_id4 )
          left join students3 as ref_2
          on (ref_1.student_id4 AND
-- 816504794
 ref_0.xxxxxxxx)
      where ref_0.xxxxxxxx %
-- 511702305
 ref_0.ttt) as subq_0
where subq_0.c2 &
-- 855636226
 VALUES
-- 1942739003
(
    subq_0.c3)