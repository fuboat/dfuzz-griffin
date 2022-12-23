select  
  subq_1.c0 as c0
from 
  (select  
        ref_1.student_id3 as c0, 
        ref_1.student_id2 as c1, 
        ref_1.student_id3 as c2, 
        ref_1.student_id2 as c3, 
        ref_1.student_id3 as c4
      from 
        (select  
                ref_0.ttt as c0, 
                ref_0.ttt as c1, 
                ref_0.student_id4 as c2, 
                ref_0.ttt as c3, 
                ref_0.ttt as c4, 
                ref_0.ttt as c5
              from 
                students3 as ref_0
              where (ref_0.xxxxxxxx OR
-- 2082360401
 ref_0.xxxxxxxx) 
                or (((1=1)) 
                  and ((1<>1)))) as subq_0
          left join students as ref_1
          on (subq_0.c2 = ref_1.student_id )
      where subq_0.c0 >=
-- 1228015056
 subq_0.c2) as subq_1
where BIN_TO_UUID
-- 1978701519
(
    null,
    subq_1.c0) *
-- 237123558
 nullif(VALUES
-- 943639044
(
      subq_1.c0),
    (select xxxxxxxx from students3)
      )