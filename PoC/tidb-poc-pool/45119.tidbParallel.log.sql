select  
  subq_0.c3 as c0
from 
  (select  
        ref_3.student_id2 as c0, 
        (select student_id2 from students)
           as c1, 
        ref_2.student_id as c2, 
        ref_3.student_id2 as c3, 
        ref_3.student_id2 as c4, 
        ref_1.xxxxxxxx as c5, 
        ref_0.ttt as c6, 
        ref_0.ttt as c7, 
        ref_2.student_id2 as c8, 
        ref_2.student_id3 as c9, 
        ref_1.student_id4 as c10
      from 
        students3 as ref_0
          inner join students3 as ref_1
              right join students as ref_2
              on ((1<>1))
            right join students as ref_3
            on (ref_2.student_id3 ||
-- 1363047085
 68)
          on ((select student_id4 from students3)
                 is not NULL)
      where (1=1)) as subq_0
where subq_0.c4 !=
-- 809005548
 VALUES
-- 409621559
(
    subq_0.c5)