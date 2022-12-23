select  
  subq_0.c4 as c0, 
  subq_0.c4 as c1, 
  subq_0.c0 as c2
from 
  (select  
          ref_0.xxxxxxxx as c0, 
          15 as c1, 
          ref_0.ttt as c2, 
          ref_0.ttt as c3, 
          ref_0.xxxxxxxx as c4, 
          ref_0.xxxxxxxx as c5, 
          ref_0.xxxxxxxx as c6, 
          ref_0.ttt as c7
        from 
          students3 as ref_0
        where ref_0.ttt %
-- 133319862
 ref_0.xxxxxxxx) as subq_0
    right join (select  
          ref_1.xxxxxxxx as c0, 
          ref_1.student_id4 as c1, 
          ref_1.ttt as c2, 
          ref_1.student_id4 as c3
        from 
          students3 as ref_1
        where ref_1.student_id4 LIKE
-- 2012444768
 ref_1.xxxxxxxx) as subq_1
    on (subq_0.c4 = subq_1.c0 )
where VALUES
-- 1543216584
(
    subq_0.c0) <>
-- 2063481264
 subq_0.c5