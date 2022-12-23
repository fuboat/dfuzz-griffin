select  
  ref_0.student_id as c0
from 
  students as ref_0
where (((select student_id2 from students)
         is not NULL) 
    or (ref_0.student_id =
-- 1607967721
 (select student_id from students)
        )) 
  or (((ref_0.student_id =
-- 1607967721
 ref_0.student_id) 
      or (EXISTS (
        select  
            ref_1.student_id2 as c0, 
            ref_2.student_id as c1, 
            ref_2.student_id2 as c2, 
            (select student_id from students)
               as c3, 
            ref_0.student_id2 as c4
          from 
            students as ref_1
              left join students as ref_2
              on (ref_0.student_id MOD
-- 1135386147
 ref_0.student_id)
          where (ref_2.student_id LIKE
-- 1602182790
 ref_1.student_id2) 
            and (ref_1.student_id MOD
-- 1135386147
 ref_2.student_id)))) 
    and ((select student_id2 from students)
         is NULL))