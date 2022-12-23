select  
  subq_0.c1 as c0, 
  subq_0.c3 as c1, 
  subq_0.c0 as c2, 
  subq_0.c3 as c3, 
  subq_0.c2 as c4, 
  subq_0.c1 as c5
from 
  (select  
        ref_2.ttt as c0, 
        case when (ref_0.ttt is NULL) 
            or (ref_2.ttt ||
-- 782183311
 ref_2.xxxxxxxx) then ref_1.student_id3 else ref_1.student_id3 end
           as c1, 
        ref_0.student_id4 as c2, 
        ref_2.ttt as c3
      from 
        students3 as ref_0
          right join students as ref_1
            inner join students3 as ref_2
            on (ref_1.student_id2 = ref_2.student_id4 )
          on (ref_2.xxxxxxxx OR
-- 313097107
 (select student_id from students)
                )
      where ref_2.student_id4 <=
-- 677013029
 LENGTH
-- 1276950646
(
          ref_1.student_id2)) as subq_0
where (VALUES
-- 926106506
(
      subq_0.c3) <>
-- 647336451
 null) 
  or (WEIGHT_STRING
-- 582406699
(
      subq_0.c2) OR
-- 313097107
 subq_0.c1)