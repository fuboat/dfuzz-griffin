select  
  subq_0.c0 as c0
from 
  (select  
          ref_0.ttt as c0
        from 
          students3 as ref_0
        where ref_0.student_id4 *
-- 65767522
 ref_0.ttt) as subq_0
    left join students as ref_1
    on (ref_1.student_id3 OR
-- 212993805
 null)
where (case when subq_0.c0 is NULL then subq_0.c0 else subq_0.c0 end
       <
-- 402263674
 (select xxxxxxxx from students3)
      ) 
  or ((ref_1.student_id3 XOR
-- 232970514
 (select xxxxxxxx from students3)
        ) 
    and (ref_1.student_id MOD
-- 1392042210
 VALUES
-- 915427417
(
        ref_1.student_id2)))