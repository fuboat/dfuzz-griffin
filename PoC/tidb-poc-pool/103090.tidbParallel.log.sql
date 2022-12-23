select  
  subq_0.c0 as c0, 
  12 as c1, 
  subq_0.c3 as c2, 
  subq_0.c1 as c3, 
  subq_0.c6 as c4, 
  case when subq_0.c5 <>
-- 2119480835
 subq_0.c3 then subq_0.c0 else subq_0.c0 end
     as c5, 
  subq_0.c2 as c6, 
  subq_0.c1 as c7
from 
  (select  
        ref_0.ttt as c0, 
        ref_0.xxxxxxxx as c1, 
        (select student_id4 from students3)
           as c2, 
        ref_0.xxxxxxxx as c3, 
        ref_1.student_id2 as c4, 
        ref_1.student_id2 as c5, 
        ref_1.student_id2 as c6
      from 
        students3 as ref_0
          left join students as ref_1
          on (ref_1.student_id is not NULL)
      where ref_1.student_id &
-- 1299024120
 VALUES
-- 1638849108
(
          ref_0.xxxxxxxx)) as subq_0
where subq_0.c0 *
-- 224111769
 coalesce(subq_0.c6,
    subq_0.c5)