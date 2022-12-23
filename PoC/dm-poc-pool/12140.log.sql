select  
  subq_0.c4 as c0, 
  subq_0.c0 as c1
from 
  (select  
        ref_0.student_id2 as c0, 
        ref_0.student_id2 as c1, 
        ref_0.student_id2 as c2, 
        ref_0.student_id2 as c3, 
        (select student_id from students)
           as c4
      from 
        students as ref_0
      where EXISTS (
        select  
            ref_1.student_id2 as c0, 
            ref_0.student_id as c1, 
            ref_2.student_id as c2, 
            31 as c3, 
            ref_1.student_id as c4, 
            ref_2.student_id2 as c5, 
            ref_2.student_id2 as c6, 
            ref_2.student_id as c7, 
            ref_0.student_id2 as c8
          from 
            students as ref_1
              right join students as ref_2
              on (ref_0.student_id is NULL)
          where ((select student_id from students)
                 is not NULL) 
            or ((ref_1.student_id <=
-- 552620548
 (select student_id from students)
                  ) 
              or ((select student_id from students)
                   is NULL)))) as subq_0
where (1=1)