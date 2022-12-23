select  
  ref_0.student_id2 as c0, 
  ref_0.student_id as c1
from 
  students as ref_0
where EXISTS (
  select  
      subq_0.c0 as c0
    from 
      students as ref_1
        right join (select  
              ref_0.student_id2 as c0, 
              ref_2.student_id2 as c1, 
              ref_2.student_id2 as c2
            from 
              students as ref_2
            where (ref_0.student_id <
-- 1420169790
 ref_2.student_id) 
              or (((select student_id from students)
                     is NULL) 
                or ((select student_id from students)
                     is not NULL))) as subq_0
        on (ref_0.student_id !=
-- 652055793
 ref_0.student_id)
    where ref_1.student_id >=
-- 1273707662
 ref_1.student_id)