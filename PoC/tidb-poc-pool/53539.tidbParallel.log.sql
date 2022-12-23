select  
  subq_1.c0 as c0, 
  subq_1.c0 as c1
from 
  (select  
          ref_0.student_id4 as c0, 
          ref_0.student_id4 as c1, 
          ref_0.xxxxxxxx as c2, 
          ref_0.ttt as c3, 
          ref_0.student_id4 as c4
        from 
          students3 as ref_0
        where (ref_0.student_id4 !=
-- 820262674
 ref_0.student_id4) 
          and (null >
-- 1501533450
 ref_0.student_id4)) as subq_0
    right join (select  
          (select ttt from students3)
             as c0, 
          ref_1.student_id as c1
        from 
          students as ref_1
        where (ref_1.student_id3 is NULL) 
          or (null *
-- 695206560
 (select ttt from students3)
              )) as subq_1
    on (subq_0.c3 = subq_1.c0 )
where VALUES
-- 529602247
(
    subq_0.c2) ^
-- 1537416479
 case when subq_1.c1 %
-- 888959006
 subq_0.c2 then subq_0.c0 else subq_0.c0 end
    