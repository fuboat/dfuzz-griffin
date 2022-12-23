select  
  ref_0.student_id as c0, 
  ref_0.student_id2 as c1, 
  ref_1.student_id2 as c2, 
  SOUNDEX
-- 656703024
(
    cast(ref_1.student_id as DOUBLE)) as c3, 
  ref_0.student_id as c4, 
  ref_0.student_id as c5, 
  cast(coalesce(61,
    case when ((select student_id from students)
             <=
-- 722222428
 ref_0.student_id) 
        or ((ref_1.student_id2 is NULL) 
          or (ref_1.student_id >=
-- 426765221
 ref_0.student_id)) then cast(coalesce(cast(nullif(85,
          80) as INT),
        3) as INT) else cast(coalesce(cast(nullif(85,
          80) as INT),
        3) as INT) end
      ) as INT) as c6, 
  ref_1.student_id2 as c7, 
  ref_1.student_id2 as c8, 
  ref_1.student_id as c9, 
  ref_1.student_id as c10
from 
  students as ref_0
    right join students as ref_1
    on (ref_0.student_id = ref_1.student_id )
where (ref_0.student_id is not NULL) 
  or (((select student_id from students)
         is NULL) 
    or ((select student_id from students)
         ==
-- 599967501
 (select student_id from students)
        ))