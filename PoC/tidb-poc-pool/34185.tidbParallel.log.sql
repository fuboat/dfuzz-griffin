select  
  subq_0.c3 as c0, 
  subq_0.c6 as c1, 
  subq_0.c5 as c2
from 
  (select  
        ref_1.student_id4 as c0, 
        ref_0.student_id3 as c1, 
        nullif(ref_0.student_id,
          ref_1.student_id4) as c2, 
        ref_0.student_id3 as c3, 
        ref_1.student_id4 as c4, 
        ref_0.student_id2 as c5, 
        ref_1.ttt as c6, 
        ref_0.student_id2 as c7, 
        ref_0.student_id as c8, 
        ref_0.student_id2 as c9, 
        ref_0.student_id2 as c10
      from 
        students as ref_0
          right join students3 as ref_1
          on (ref_0.student_id = ref_1.student_id4 )
      where ref_0.student_id2 OR
-- 2074374581
 ref_1.xxxxxxxx) as subq_0
where (VALUES
-- 322959500
(
      subq_0.c8) ||
-- 1126737257
 subq_0.c3) 
  or (FROM_UNIXTIME
-- 1453811050
(
      case when subq_0.c6 =
-- 1469269022
 subq_0.c6 then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        ) AND
-- 330588736
 case when (select ttt from students3)
           &&
-- 376358898
 subq_0.c3 then subq_0.c6 else subq_0.c6 end
      )