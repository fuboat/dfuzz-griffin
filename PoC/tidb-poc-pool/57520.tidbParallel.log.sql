select  
  subq_0.c2 as c0, 
  subq_0.c2 as c1
from 
  students3 as ref_0
    left join (select  
          ref_1.xxxxxxxx as c0, 
          62 as c1, 
          ref_2.xxxxxxxx as c2
        from 
          students3 as ref_1
            inner join students3 as ref_2
            on (null ^
-- 1894120867
 ref_2.ttt)
        where ref_2.ttt <=
-- 545320585
 ref_1.student_id4) as subq_0
    on (subq_0.c1 is NULL)
where (case when ref_0.ttt /
-- 1589221326
 VALUES
-- 1993393988
(
          subq_0.c2) then nullif(subq_0.c1,
        ref_0.student_id4) else nullif(subq_0.c1,
        ref_0.student_id4) end
       MOD
-- 1777080124
 ref_0.xxxxxxxx) 
  and ((ref_0.ttt OR
-- 142611409
 subq_0.c1) 
    and (subq_0.c0 >
-- 144511610
 subq_0.c1))