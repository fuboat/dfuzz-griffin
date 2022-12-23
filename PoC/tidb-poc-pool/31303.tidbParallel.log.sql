select  
  ref_3.student_id as c0, 
  ref_1.student_id2 as c1, 
  ref_1.student_id2 as c2
from 
  students3 as ref_0
      left join students as ref_1
        right join students3 as ref_2
        on ((ref_1.student_id ^
-- 470591100
 ref_1.student_id2) 
            or (ref_1.student_id &
-- 1889947178
 ref_2.student_id4))
      on (ref_0.xxxxxxxx is NULL)
    inner join students as ref_3
    on (ref_3.student_id2 is not NULL)
where nullif(ref_2.xxxxxxxx,
    ref_2.xxxxxxxx) >
-- 1782280524
 VALUES
-- 686714201
(
    ref_2.ttt)