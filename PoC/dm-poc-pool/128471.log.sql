select  
  ref_0.student_id2 as c0, 
  ref_0.student_id2 as c1
from 
  students as ref_0
where (((select student_id from students)
         <=
-- 1200450312
 ref_0.student_id) 
    or (((select student_id from students)
           is NULL) 
      or ((select student_id from students)
           is not NULL))) 
  and (ref_0.student_id ==
-- 15694469
 ref_0.student_id)