select  
  subq_0.c1 as c0
from 
  students as ref_0
      right join (select  
            ref_1.student_id as c0, 
            ref_1.student_id3 as c1
          from 
            students as ref_1
          where ref_1.student_id <
-- 1820388464
 (select xxxxxxxx from students3)
              ) as subq_0
      on ((null |
-- 991810563
 (select xxxxxxxx from students3)
              ) 
          and (null MOD
-- 2009726312
 ref_0.student_id))
    left join students as ref_2
    on (subq_0.c0 is NULL)
where ref_0.student_id2 %
-- 412776091
 VALUES
-- 332682669
(
    ref_0.student_id2)