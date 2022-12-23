select  
  subq_0.c2 as c0, 
  subq_0.c4 as c1
from 
  (select  
        ref_1.student_id4 as c0, 
        ref_1.xxxxxxxx as c1, 
        ref_1.xxxxxxxx as c2, 
        ref_0.ttt as c3, 
        ref_1.xxxxxxxx as c4, 
        ref_0.xxxxxxxx as c5
      from 
        students3 as ref_0
          right join students3 as ref_1
          on (ref_0.ttt = ref_1.ttt )
      where ref_1.student_id4 =
-- 1389867269
 null) as subq_0
where (coalesce(subq_0.c2,
      DAYOFYEAR
-- 888830763
(
        subq_0.c3)) %
-- 572660336
 subq_0.c0) 
  or (((select ttt from students3)
         =
-- 1335939811
 VALUES
-- 103827878
(
        subq_0.c4)) 
    and (((1=1)) 
      and (((select xxxxxxxx from students3)
             >=
-- 1983690368
 null) 
        or ((86 is NULL) 
          or ((1=1))))))