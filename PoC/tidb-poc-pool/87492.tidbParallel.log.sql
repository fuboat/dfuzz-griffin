select  
  subq_0.c0 as c0, 
  ref_0.student_id4 as c1, 
  subq_0.c0 as c2
from 
  students3 as ref_0
    left join (select  
            ref_1.student_id3 as c0
          from 
            students as ref_1
          where (select student_id4 from students3)
               /
-- 1600141235
 ref_1.student_id3) as subq_0
      inner join students3 as ref_2
      on (ref_2.student_id4 >
-- 1169112570
 ref_2.xxxxxxxx)
    on (ref_0.ttt |
-- 2063987369
 ref_2.ttt)
where ref_2.xxxxxxxx OR
-- 1814529808
 INET_NTOA
-- 1888825766
(
    VALUES
-- 1868172425
(
      ref_0.ttt))