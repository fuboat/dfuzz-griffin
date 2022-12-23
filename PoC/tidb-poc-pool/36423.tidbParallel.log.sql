select  
  ref_1.ttt as c0, 
  subq_0.c0 as c1, 
  ref_1.student_id4 as c2, 
  subq_0.c4 as c3
from 
  (select  
          ref_0.student_id as c0, 
          ref_0.student_id as c1, 
          (select student_id from students)
             as c2, 
          ref_0.student_id as c3, 
          ref_0.student_id2 as c4
        from 
          students as ref_0
        where (select xxxxxxxx from students3)
             is not NULL) as subq_0
    left join students3 as ref_1
    on ((ref_1.ttt |
-- 1320235362
 ref_1.ttt) 
        or ((ref_1.ttt >=
-- 2123100731
 ref_1.ttt) 
          and (subq_0.c1 |
-- 726857769
 ref_1.ttt)))
where (VALUES
-- 915427417
(
      ref_1.xxxxxxxx) &&
-- 237123558
 ref_1.xxxxxxxx) 
  or (ref_1.ttt =
-- 2059509848
 ref_1.xxxxxxxx)