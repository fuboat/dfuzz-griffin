select  
  78 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  subq_0.c2 as c3, 
  subq_0.c8 as c4, 
  subq_0.c4 as c5, 
  subq_0.c5 as c6, 
  subq_0.c0 as c7, 
  subq_0.c7 as c8, 
  subq_0.c0 as c9, 
  subq_0.c3 as c10, 
  subq_0.c1 as c11, 
  subq_0.c8 as c12, 
  subq_0.c7 as c13, 
  coalesce(subq_0.c1,
    subq_0.c1) as c14, 
  (select xxxxxxxx from students3)
     as c15
from 
  (select  
        ref_1.student_id4 as c0, 
        ref_1.ttt as c1, 
        ref_0.student_id2 as c2, 
        ref_0.student_id as c3, 
        ref_1.ttt as c4, 
        ref_1.xxxxxxxx as c5, 
        ref_0.student_id as c6, 
        ref_0.student_id3 as c7, 
        ref_0.student_id3 as c8
      from 
        students as ref_0
          left join students3 as ref_1
          on (ref_1.xxxxxxxx |
-- 1210750266
 ref_1.ttt)
      where ref_1.xxxxxxxx ||
-- 1247655423
 ref_0.student_id3) as subq_0
where VALUES
-- 1882417411
(
    subq_0.c8) <>
-- 1820456432
 subq_0.c5