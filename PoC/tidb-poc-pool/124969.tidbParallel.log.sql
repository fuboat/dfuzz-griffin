select  
  subq_0.c1 as c0, 
  subq_0.c1 as c1, 
  subq_0.c0 as c2, 
  subq_0.c4 as c3, 
  COS
-- 1540846267
(
    subq_0.c0) as c4
from 
  (select  
        ref_1.student_id4 as c0, 
        ref_0.xxxxxxxx as c1, 
        ref_0.ttt as c2, 
        nullif(ref_0.ttt,
          (select ttt from students3)
            ) as c3, 
        ref_0.ttt as c4
      from 
        students3 as ref_0
          left join students3 as ref_1
          on (ref_0.ttt is not NULL)
      where VALUES
-- 925357509
(
          ref_1.ttt) <
-- 1012502954
 ref_1.ttt) as subq_0
where subq_0.c1 XOR
-- 553160358
 subq_0.c4