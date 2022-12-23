select  
  subq_0.c0 as c0
from 
  (select  
        ref_0.ttt as c0, 
        ref_0.student_id4 as c1, 
        ref_4.xxxxxxxx as c2, 
        ref_1.student_id2 as c3
      from 
        students3 as ref_0
            inner join students as ref_1
              inner join students as ref_2
              on ((select ttt from students3)
                     ^
-- 1609432971
 null)
            on (ref_0.student_id4 = ref_2.student_id )
          right join students as ref_3
            inner join students3 as ref_4
            on (ref_3.student_id2 is not NULL)
          on (ref_4.student_id4 /
-- 726973027
 ref_0.xxxxxxxx)
      where ref_4.xxxxxxxx <
-- 1351629795
 ref_3.student_id2) as subq_0
where VALUES
-- 122436162
(
    subq_0.c0) =
-- 1522624960
 subq_0.c3