select  
  subq_0.c6 as c0
from 
  (select  
        concat
-- 1696549109
(
          ref_0.xxxxxxxx,
          ref_0.ttt) as c0, 
        ref_1.student_id4 as c1, 
        ref_1.ttt as c2, 
        ref_1.ttt as c3, 
        96 as c4, 
        ref_1.ttt as c5, 
        63 as c6
      from 
        students3 as ref_0
          left join students3 as ref_1
          on (ref_0.ttt is NULL)
      where ((1=1)) 
        and (VALUES
-- 925357509
(
            ref_0.ttt) MOD
-- 1665204916
 ref_1.ttt)) as subq_0
where (1=1)