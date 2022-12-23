select  
  coalesce(subq_0.c0,
    subq_0.c1) as c0, 
  89 as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5
from 
  (select  
        ref_1.student_id2 as c0, 
        ref_0.student_id2 as c1
      from 
        students as ref_0
          left join students as ref_1
            left join students3 as ref_2
            on (ref_1.student_id = ref_2.student_id4 )
          on (ref_2.ttt >
-- 596684635
 ref_2.xxxxxxxx)
      where ref_2.xxxxxxxx >=
-- 626728584
 VALUES
-- 696200156
(
          ref_2.xxxxxxxx)) as subq_0
where subq_0.c1 is not NULL