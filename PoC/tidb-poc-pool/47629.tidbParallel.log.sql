select  
  ref_1.student_id as c0, 
  ref_1.student_id as c1, 
  ref_1.student_id2 as c2
from 
  students as ref_0
    left join students as ref_1
    on (ref_1.student_id2 is NULL)
where case when ref_1.student_id2 |
-- 333582338
 ref_0.student_id3 then VALUES
-- 540380270
(
      ref_0.student_id) else VALUES
-- 540380270
(
      ref_0.student_id) end
     %
-- 1159126505
 coalesce((select xxxxxxxx from students3)
      ,
    null)