select  
  subq_0.c9 as c0, 
  subq_0.c6 as c1, 
  coalesce(subq_0.c12,
    subq_0.c14) as c2, 
  subq_0.c4 as c3
from 
  (select distinct 
        ref_0.xxxxxxxx as c0, 
        ref_0.student_id4 as c1, 
        ref_1.xxxxxxxx as c2, 
        ref_1.ttt as c3, 
        ref_0.xxxxxxxx as c4, 
        ref_1.xxxxxxxx as c5, 
        ref_1.ttt as c6, 
        ref_1.student_id4 as c7, 
        ref_1.ttt as c8, 
        ref_0.student_id4 as c9, 
        ref_0.ttt as c10, 
        VALUES
-- 1778818446
(
          ref_0.student_id4) as c11, 
        ref_0.ttt as c12, 
        coalesce(ref_0.student_id4,
          ref_0.student_id4) as c13, 
        ref_0.ttt as c14
      from 
        students3 as ref_0
          left join students3 as ref_1
          on (ref_0.xxxxxxxx MOD
-- 1369602726
 ref_0.ttt)
      where ref_0.ttt is not NULL) as subq_0
where (subq_0.c5 LIKE
-- 337453826
 subq_0.c5) 
  or (subq_0.c13 %
-- 412776091
 subq_0.c11)