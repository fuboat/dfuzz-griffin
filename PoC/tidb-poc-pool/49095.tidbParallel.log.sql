select  
  26 as c0, 
  ref_2.student_id2 as c1, 
  subq_0.c4 as c2, 
  ref_1.ttt as c3, 
  ref_1.ttt as c4, 
  subq_0.c3 as c5, 
  JSON_EXTRACT
-- 1159357860
(
    subq_0.c2,
    ref_0.ttt) as c6
from 
  students3 as ref_0
    left join students3 as ref_1
        left join students as ref_2
        on (ref_2.student_id <>
-- 2106356264
 ref_2.student_id3)
      inner join (select  
            ref_3.student_id as c0, 
            60 as c1, 
            ref_4.ttt as c2, 
            ref_4.ttt as c3, 
            ref_4.student_id4 as c4
          from 
            students as ref_3
              left join students3 as ref_4
              on (ref_3.student_id2 AND
-- 335322394
 ref_4.xxxxxxxx)
          where ref_4.xxxxxxxx ||
-- 277944539
 ref_3.student_id3) as subq_0
      on ((1=1))
    on ((select student_id4 from students3)
           <
-- 213576803
 (select student_id4 from students3)
          )
where VALUES
-- 1058725017
(
    ref_1.xxxxxxxx) LIKE
-- 1213302451
 subq_0.c3