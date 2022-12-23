select  
  ref_0.student_id as c0
from 
  students as ref_0
where (((select student_id2 from students)
         is NULL) 
    or (ref_0.student_id >=
-- 869635587
 (select student_id from students)
        )) 
  or ((select student_id2 from students)
       is not NULL)