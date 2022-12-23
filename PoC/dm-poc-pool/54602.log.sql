select  
  ref_0.student_id2 as c0, 
  case when ref_0.student_id LIKE
-- 1988180139
 ref_0.student_id2 then ref_0.student_id else ref_0.student_id end
     as c1
from 
  students as ref_0
where (((select student_id2 from students)
         is not NULL) 
    or ((select student_id2 from students)
         is NULL)) 
  or ((select student_id from students)
       =
-- 1740060707
 ref_0.student_id)