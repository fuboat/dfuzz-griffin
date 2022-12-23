select  
  subq_0.c1 as c0, 
  subq_0.c2 as c1, 
  coalesce(subq_0.c1,
    subq_0.c2) as c2
from 
  (select  
        ref_1.student_id as c0, 
        22 as c1, 
        ref_1.student_id3 as c2, 
        ref_1.student_id as c3, 
        ref_0.xxxxxxxx as c4
      from 
        students3 as ref_0
          right join students as ref_1
          on (ref_0.ttt <>
-- 423873964
 ref_1.student_id3)
      where ref_0.ttt ^
-- 617983534
 VALUES
-- 1332992448
(
          ref_1.student_id2)) as subq_0
where coalesce(subq_0.c0,
    subq_0.c2) is NULL