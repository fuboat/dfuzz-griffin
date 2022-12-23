select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1
from 
  (select  
          ref_0.student_id3 as c0
        from 
          students as ref_0
        where (ref_0.student_id2 is not NULL) 
          and (ref_0.student_id =
-- 324763920
 ref_0.student_id2)) as subq_0
    left join students3 as ref_1
    on (subq_0.c0 = ref_1.student_id4 )
where nullif(VALUES
-- 1612071710
(
      ref_1.ttt),
    subq_0.c0) |
-- 272020127
 ref_1.ttt