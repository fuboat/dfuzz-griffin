select  
  subq_0.c0 as c0, 
  (select student_id4 from students3)
     as c1, 
  subq_0.c0 as c2, 
  subq_0.c2 as c3
from 
  (select  
        ref_0.xxxxxxxx as c0, 
        ref_1.student_id2 as c1, 
        ref_0.student_id4 as c2, 
        coalesce(ref_1.student_id3,
          ref_1.student_id3) as c3, 
        ref_1.student_id2 as c4
      from 
        students3 as ref_0
          right join students as ref_1
          on ((ref_0.xxxxxxxx OR
-- 1817367798
 ref_0.ttt) 
              and (ref_0.student_id4 <
-- 1600371097
 ref_0.xxxxxxxx))
      where (1=1)) as subq_0
where VALUES
-- 822660461
(
    subq_0.c2) OR
-- 1090778224
 nullif(subq_0.c0,
    subq_0.c0)