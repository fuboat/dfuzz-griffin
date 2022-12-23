select  
  ref_0.student_id2 as c0, 
  ref_0.student_id as c1, 
  ref_0.student_id2 as c2, 
  subq_0.c4 as c3, 
  subq_0.c0 as c4, 
  case when subq_0.c0 !=
-- 464837581
 case when subq_0.c3 MOD
-- 493886463
 cast(nullif(ref_0.student_id,
            subq_0.c0) as DOUBLE) then subq_0.c4 else subq_0.c4 end
         then case when (1<>1) then 4 else 4 end
       else case when (1<>1) then 4 else 4 end
       end
     as c5
from 
  students as ref_0
    inner join (select  
          ref_1.student_id as c0, 
          ref_1.student_id2 as c1, 
          ref_1.student_id2 as c2, 
          (select student_id from students)
             as c3, 
          ref_1.student_id as c4, 
          ref_1.student_id2 as c5
        from 
          students as ref_1
        where ((select student_id from students)
               is NULL) 
          or ((ref_1.student_id <=
-- 102524643
 (select student_id from students)
                ) 
            or (((select student_id from students)
                   is not NULL) 
              or ((select student_id from students)
                   <=
-- 102524643
 ref_1.student_id)))) as subq_0
    on ((1=1))
where (1=1)