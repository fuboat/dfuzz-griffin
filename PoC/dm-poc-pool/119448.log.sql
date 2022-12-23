select  
  subq_0.c0 as c0
from 
  (select  
        ref_3.student_id2 as c0
      from 
        students as ref_0
            left join students as ref_1
              right join students as ref_2
                left join students as ref_3
                  inner join students as ref_4
                  on (ref_3.student_id MOD
-- 695466127
 ref_4.student_id)
                on (ref_4.student_id2 is NULL)
              on (ref_1.student_id = ref_4.student_id )
            on (ref_2.student_id2 is NULL)
          left join students as ref_5
            inner join students as ref_6
            on (ref_6.student_id <=
-- 1434322197
 ref_5.student_id)
          on ((ref_1.student_id =
-- 1779289672
 ref_1.student_id) 
              or (ref_4.student_id LIKE
-- 415522325
 (select student_id from students)
                  ))
      where (((select student_id2 from students)
               is not NULL) 
          or ((ref_1.student_id2 is not NULL) 
            and ((select student_id from students)
                 >
-- 1528806445
 ref_5.student_id))) 
        or ((select student_id2 from students)
             is NULL)) as subq_0
where ((1=1)) 
  or (subq_0.c0 is not NULL)