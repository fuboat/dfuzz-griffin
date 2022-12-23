select  
  subq_0.c0 as c0, 
  subq_0.c1 as c1, 
  FROM_UNIXTIME
-- 1982840553
(
    (select student_id4 from students3)
      ,
    coalesce((select xxxxxxxx from students3)
        ,
      null)) as c2, 
  subq_0.c1 as c3, 
  subq_0.c0 as c4, 
  subq_0.c1 as c5
from 
  (select  
        ref_1.ttt as c0, 
        ref_1.student_id4 as c1
      from 
        students as ref_0
          right join students3 as ref_1
          on (ref_0.student_id3 = ref_1.student_id4 )
      where ref_0.student_id3 >
-- 1805620848
 VALUES
-- 1499833713
(
          ref_0.student_id)) as subq_0
where 2 LIKE
-- 719713118
 degrees
-- 1858287797
(
    subq_0.c1)