select  
  (select student_id3 from students)
     as c0, 
  subq_0.c0 as c1
from 
  (select  
        VALUES
-- 2049678619
(
          ref_0.xxxxxxxx) as c0, 
        ref_0.xxxxxxxx as c1, 
        ref_1.student_id4 as c2
      from 
        students3 as ref_0
          right join students3 as ref_1
          on (null /
-- 1313365118
 ref_1.xxxxxxxx)
      where (((1=1)) 
          or ((1=1))) 
        and (((1<>1)) 
          or ((((1=1)) 
              or (ref_0.xxxxxxxx AND
-- 1771503883
 ref_1.student_id4)) 
            and (ref_1.xxxxxxxx is NULL)))) as subq_0
where (subq_0.c1 |
-- 572515463
 subq_0.c2) 
  or (subq_0.c0 <>
-- 2088606287
 subq_0.c2)