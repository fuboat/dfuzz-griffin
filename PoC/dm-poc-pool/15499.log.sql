select  
  ref_1.student_id2 as c0
from 
  students as ref_0
    left join students as ref_1
    on (ref_0.student_id2 LIKE
-- 847922494
 ref_0.student_id)
where ((ref_1.student_id =
-- 1740060707
 ref_1.student_id) 
    or ((select student_id2 from students)
         is not NULL)) 
  or ((select student_id2 from students)
       is NULL)