select  
  LOCATE
-- 783175739
(
    subq_0.c0,
    subq_0.c0) as c0, 
  subq_0.c2 as c1, 
  subq_0.c1 as c2
from 
  (select  
        ref_1.xxxxxxxx as c0, 
        ref_2.ttt as c1, 
        ref_0.student_id4 as c2, 
        ref_2.ttt as c3, 
        ref_2.student_id4 as c4, 
        ref_2.student_id4 as c5, 
        100 as c6
      from 
        students3 as ref_0
            right join students3 as ref_1
            on (ref_0.xxxxxxxx = ref_1.xxxxxxxx )
          inner join students3 as ref_2
          on (ref_1.xxxxxxxx %
-- 135497281
 ref_2.ttt)
      where ref_2.xxxxxxxx is NULL) as subq_0
where (((subq_0.c5 &&
-- 1469834481
 VALUES
-- 1001271361
(
          subq_0.c4)) 
      or (subq_0.c6 is NULL)) 
    and (((1=1)) 
      and ((select xxxxxxxx from students3)
           LIKE
-- 1329202900
 subq_0.c1))) 
  and (subq_0.c3 <
-- 1398295499
 subq_0.c0)