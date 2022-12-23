select  
  subq_0.c3 as c0, 
  subq_0.c1 as c1, 
  subq_0.c0 as c2
from 
  (select  
        ref_0.student_id as c0, 
        ref_1.student_id2 as c1, 
        ref_0.student_id as c2, 
        ref_0.student_id2 as c3, 
        ref_0.student_id as c4
      from 
        students as ref_0
          right join students as ref_1
          on ((1<>1))
      where (((select student_id from students)
               is not NULL) 
          or (ref_0.student_id ==
-- 1504573876
 ref_0.student_id)) 
        or ((select student_id from students)
             is NULL)) as subq_0
where (subq_0.c2 <
-- 1354205010
 subq_0.c2) 
  or (EXISTS (
    select  
        ref_2.student_id2 as c0, 
        subq_0.c3 as c1, 
        ref_2.student_id2 as c2, 
        ref_2.student_id2 as c3, 
        subq_0.c2 as c4
      from 
        students as ref_2
      where subq_0.c2 <=
-- 1774700216
 subq_0.c2))