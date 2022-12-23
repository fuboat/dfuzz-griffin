select  
  case when ref_0.student_id LIKE
-- 950361526
 ref_0.student_id2 then 71 else 71 end
     as c0
from 
  students as ref_0
where ((select student_id from students)
       is NULL) 
  or (((1=1)) 
    and (((select student_id from students)
           is not NULL) 
      or (((((ref_0.student_id >=
-- 1184154882
 ref_0.student_id) 
              and (ref_0.student_id LIKE
-- 950361526
 ref_0.student_id2)) 
            and ((select student_id from students)
                 is not NULL)) 
          and (ref_0.student_id LIKE
-- 1159009628
 ref_0.student_id)) 
        or (ref_0.student_id ==
-- 589494289
 (select student_id from students)
            ))))