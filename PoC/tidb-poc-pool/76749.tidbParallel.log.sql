select  
  ref_0.ttt as c0, 
  ref_2.student_id4 as c1
from 
  students3 as ref_0
    left join (select  
              ref_1.student_id3 as c0
            from 
              students as ref_1
            where (1=1)) as subq_0
        left join students3 as ref_2
        on ((1<>1))
      inner join students3 as ref_3
      on (coalesce(ref_3.ttt,
            ref_2.ttt) ^
-- 1001089438
 ref_2.student_id4)
    on (ref_3.student_id4 |
-- 1372261796
 ref_0.xxxxxxxx)
where (JSON_KEYS
-- 71061648
(
      ref_2.xxxxxxxx) &&
-- 402724286
 ref_0.ttt) 
  and ((subq_0.c0 ^
-- 712633417
 coalesce(ref_2.student_id4,
        ref_3.student_id4)) 
    or (VALUES
-- 1594643385
(
        ref_3.ttt) *
-- 150122846
 ref_0.xxxxxxxx))