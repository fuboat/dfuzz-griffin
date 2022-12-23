select  
  ref_2.student_id4 as c0, 
  11 as c1, 
  24 as c2
from 
  students3 as ref_0
    left join (select  
            ref_1.student_id3 as c0
          from 
            students as ref_1
          where ref_1.student_id3 |
-- 1590713053
 null) as subq_0
      left join students3 as ref_2
      on ((select ttt from students3)
             is not NULL)
    on (ref_2.xxxxxxxx <>
-- 1340756446
 subq_0.c0)
where VALUES
-- 929885154
(
    ref_2.xxxxxxxx) <>
-- 121101940
 ref_2.student_id4